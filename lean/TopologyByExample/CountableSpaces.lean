/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchTip
public import TopologyByExample.Spaces.BranchTipCoherence
public import TopologyByExample.Spaces.BranchTipMore
public import TopologyByExample.Spaces.CofiniteSpokes
public import TopologyByExample.Spaces.CofiniteTree
public import TopologyByExample.Spaces.CofiniteTreeBasis
public import TopologyByExample.Spaces.CofiniteTreeCompact
public import TopologyByExample.Spaces.CofiniteTreeCovers
public import TopologyByExample.Spaces.CofiniteTreeSequences
public import TopologyByExample.Spaces.CompactChainFan
public import TopologyByExample.Spaces.CompactChainFanCofinite
public import TopologyByExample.Spaces.CompactChainFanConnected
public import TopologyByExample.Spaces.CompactChainFanCover
public import TopologyByExample.Spaces.CompactChainFanLimits
public import TopologyByExample.Spaces.CompactChainFanRational
public import TopologyByExample.Spaces.CompactLeafLimit
public import TopologyByExample.Spaces.ConeTree
public import TopologyByExample.Spaces.DispersionWedges
public import TopologyByExample.Spaces.DyadicBouquet
public import TopologyByExample.Spaces.GolombFan
public import TopologyByExample.Spaces.GolombFanCells
public import TopologyByExample.Spaces.KirchPrivateTree
public import TopologyByExample.Spaces.MarkedRationals
public import TopologyByExample.Spaces.ParityPath
public import TopologyByExample.Spaces.ParityTree
public import TopologyByExample.Spaces.ParityTreeBasis
public import TopologyByExample.Spaces.ParityTreeLimits
public import TopologyByExample.Spaces.ParityTreeLocal
public import TopologyByExample.Spaces.ParityTreePoints
public import TopologyByExample.Spaces.PrivateFiniteLower
public import TopologyByExample.Spaces.PuncturedRows
public import TopologyByExample.Spaces.RayTip
public import TopologyByExample.Spaces.SelectorLadder
public import TopologyByExample.Spaces.ShrinkingTreeWedge
public import TopologyByExample.Spaces.SplitSpokes
public import TopologyByExample.Spaces.UltrafilterBlockTree
public import TopologyByExample.Spaces.UpperFaces
public import TopologyByExample.Theorems.AlexandrovSequences
public import TopologyByExample.Theorems.CoherentAlexandrovProduct
public import TopologyByExample.Theorems.CoherentSeparation
public import TopologyByExample.Theorems.CompactLeaves
public import TopologyByExample.Theorems.DispersionCompact
public import TopologyByExample.Theorems.DoubleLayer
public import TopologyByExample.Theorems.DoubleLayerCompact
public import TopologyByExample.Theorems.DoubleLayerRegular
public import TopologyByExample.Theorems.DoubleLower
public import TopologyByExample.Theorems.ExtremalCover
public import TopologyByExample.Theorems.FiniteLeafCovers
public import TopologyByExample.Theorems.FiniteLeafExtension
public import TopologyByExample.Theorems.FiniteLeafSequences
public import TopologyByExample.Theorems.FiniteLower
public import TopologyByExample.Theorems.FiniteLowerCovers
public import TopologyByExample.Theorems.FiniteSupportLocal
public import TopologyByExample.Theorems.KCAlexandrovProduct
public import TopologyByExample.Theorems.LeafLimit
public import TopologyByExample.Theorems.MoreCoherentProducts
public import TopologyByExample.Theorems.OnePointIsolated
public import TopologyByExample.Theorems.OpenExtensionRegular
public import TopologyByExample.Theorems.PrivateCoherence
public import TopologyByExample.Theorems.PrivateConvergence
public import TopologyByExample.Theorems.PrivateCovers
public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.PrivateKC
public import TopologyByExample.Theorems.PrivateLimits
public import TopologyByExample.Theorems.PrivatePaths
public import TopologyByExample.Theorems.PrivateSeparation
public import TopologyByExample.Theorems.PrivateStar
public import TopologyByExample.Theorems.ScatteredLocalPaths
public import TopologyByExample.Theorems.SemiregularBaire
public import TopologyByExample.Theorems.SequentialLower
public import TopologyByExample.Theorems.SequentialOnePoint
public import TopologyByExample.Theorems.StarBasic
public import TopologyByExample.Theorems.StarCoherent
public import TopologyByExample.Theorems.StarCovers
public import TopologyByExample.Theorems.StarTransfers
public import TopologyByExample.Theorems.UpperVietorisFiniteBasis
public import TopologyByExample.Theorems.UpperVietorisFiniteCompact
public import TopologyByExample.Theorems.UpperVietorisFiniteLocal
public import TopologyByExample.Theorems.WedgeNonregular
public import TopologyByExample.Theorems.WedgeRegular

/-!
# Countable spaces and their constructions

This entry point collects examples and transfer theorems for countable
spaces, including fans, trees, extensions, wedges and finite hyperspaces.
Individual constructions can also be imported separately.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/
