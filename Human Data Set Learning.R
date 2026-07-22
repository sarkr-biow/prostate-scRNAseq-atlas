library(Seurat)
library(ggplot2)

hupsa <- readRDS("/Users/rtfxg/Documents/scRNAseq_Prostate/Data/HuPSA_share.rds")
new.cluster.ids <- c("Plasma", "AdPCa_Proliferating", "Dendritic", "Monocyte", 
                     "AdPCa_AR+_1", "Macrophage", "Fibroblast", "Pericyte", 
                     "AdPCa_ARlo", "T_proliferating", "SM", "T_CD8", "Club", 
                     "Endothelial", "Normal", "T_CD4", "B", "NK", "AdPCa_ARhi", 
                     "Mast", "KRT7", "AdPCa_AR+_2", "Basal", "AdPCa_AR+_3",
                     "Progenitor_like", "NEPCa")

names(new.cluster.ids) <- levels(hupsa)

hupsa <- RenameIdents(hupsa, new.cluster.ids)
Idents(hupsa) <- factor(Idents(hupsa), levels = c("Normal", "AdPCa_AR+_1", "AdPCa_AR+_2", "AdPCa_AR+_3", "AdPCa_ARhi", "AdPCa_ARlo", "AdPCa_Proliferating", "Basal", "Club", "KRT7", "Progenitor_like", "NEPCa", "Fibroblast", "SM", "Pericyte", "Endothelial", "T_CD4", "T_CD8", "T_proliferating", "NK", "B", "Plasma", "Mast", "Monocyte", "Macrophage", "Dendritic"))

DimPlot(hupsa, reduction = "umap", label = TRUE, repel = TRUE)

my_marker_genes <- c("KLK3", "KRT5", "KRT7", "CHGA")
DotPlot(hupsa, features = my_marker_genes)

hupsa_ad <- subset(x = hupsa, idents = c("Normal", "AdPCa_AR+_1", "AdPCa_AR+_2", "AdPCa_AR+_3", "AdPCa_ARhi", "AdPCa_ARlo", "AdPCa_Proliferating"))
hupsa_ad <- RunUMAP(hupsa_ad, dims = 1:30)

FeaturePlot(hupsa_ad, features = "KLK3", label = TRUE)
VlnPlot(hupsa_ad, features = "KLK3", pt.size = 0)

my_new_markers <- FindMarkers(hupsa_ad,
                              ident.1 = "AdPCa_ARhi",
                              ident.2 = "Normal",
                              min.pct = 0.25,
                              logic.threshold = 0.5)


head(my_new_markers,n=5)

table(hupsa_ad$histo)
table(Idents(hupsa_ad),hupsa_ad$histo)









