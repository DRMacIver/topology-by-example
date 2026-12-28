"""Structured relational knowledge base for the topological space query engine.

Records Lean-verified property transfers across qualified embeddings and
continuous surjections, plus notable concrete embeddings/surjections between
canonical spaces. Extends :mod:`topology_by_example.relational`.
"""
from __future__ import annotations

from typing import Any


def _eq(closed: bool = False, open_: bool = False, dense: bool = False) -> dict[str, bool]:
    return {"closed": closed, "open": open_, "dense": dense}


def _mq(
    open_: bool = False,
    closed: bool = False,
    quotient: bool = False,
    perfect: bool = False,
) -> dict[str, bool]:
    if perfect:
        closed = True
    if open_ or closed:
        quotient = True
    return {"open": open_, "closed": closed, "quotient": quotient, "perfect": perfect}


def _embedding(premise: str, conclusion: str, module: str, term: str, *,
               image: str = "", guards: tuple[tuple[str, str, bool], ...] = (),
               forward: bool = False) -> dict[str, Any]:
    """An implication on a single embedding. Guards are relative to its direction."""
    flags = [q.replace("~", "not-") for q in image.split()]
    qualifiers = {q.replace("-", "_"): True for q in flags}
    name = "-".join(["ambient" if forward else "subspace", *flags, premise,
                     *(p for _, p, _ in guards), conclusion])
    return {
        "id": name, "relation": "embeds", "embed_quals": {**_eq(), **qualifiers},
        "embedding_forward": forward,
        "premise_prop": premise, "conclusion_prop": conclusion, "guards": guards,
        "lean_module": module, "lean_term": term,
    }


def _restriction_transfers():
    """Pass a property to the subspace using its library theorem."""
    base = "TopologyByExample.Theorems."
    for p, module, term in (
        ("alexandrov", "AlexandrovDiscrete", "hf.isInducing.alexandrovDiscrete"),
        ("noetherian", "NoetherianSpace", "hf.isInducing.noetherianSpace"),
        ("perfectly-normal", "Separation.GDelta", "hf.isInducing.perfectlyNormalSpace"),
        ("urysohn", "Separation.Regular", "hf.t25Space"),
    ):
        yield _embedding(p, p, "Mathlib.Topology." + module, term)
    for p, term in (
        ("cardinality-at-most-c", "(Cardinal.mk_le_of_injective hf.injective).trans hp"),
        ("cardinality-at-most-2-to-c", "(Cardinal.mk_le_of_injective hf.injective).trans hp"),
        ("cardinality-less-than-2-to-c", "lt_of_le_of_lt (Cardinal.mk_le_of_injective hf.injective) hp"),
    ):
        yield _embedding(p, p, "Mathlib.SetTheory.Cardinal.Order", term)
    yield _embedding("cardinality-aleph-one", "cardinality-aleph-one", base + "CardinalBoundTransfers",
                     "((Cardinal.mk_le_of_injective hf.injective).trans hp.le).antisymm "
                     "(Cardinal.aleph_one_le_iff.mpr (lt_of_not_ge "
                     "(mt Cardinal.mk_le_aleph0_iff.mp hg0)))", guards=(("source", "countable", False),))
    for p, module, term in (
        ("below-measurable", "BelowMeasurable", "BelowMeasurable.of_injective hf.injective hp"),
        ("artinian", "ArtinianCoversBase", "ArtinianSpace.of_isInducing hf.isInducing"),
        ("countable-dimensional", "DimensionSmallClasses",
         "CountableDimensionalSpace.of_isInducing hf.isInducing"),
        ("partition-topology", "PseudoProperties", "PartitionTopologySpace.of_inducing hf.isInducing"),
        ("p-space", "PSpaces", "PSpace.of_isInducing hf.isInducing"),
        ("ultrametrizable", "CompleteProperties", "UltrametrizableSpace.of_embedding hf"),
        ("locally-pseudometrizable", "PseudoProperties", "LocallyPseudoMetrizableSpace.of_embedding hf"),
        ("embeddable-in-euclidean-space", "TinyBundle045", "EuclideanEmbeddable.of_embedding hf hp"),
        ("door", "Door", "DoorSpace.of_embedding hf"),
        ("has-cofinite-topology", "Door", "HasCofiniteTopology.of_embedding hf"),
        ("monotonically-normal", "Collectionwise", "monotoneNormal_of_embedding hf"),
        ("hereditarily-collectionwise-normal", "Collectionwise", "hereditaryCollectionwise_of_embedding hf"),
        ("strongly-kc", "ClosedRetracts", "stronglyKC_of_embedding hf"),
        ("gdelta-space", "SeparationMore", "GDeltaSpace.of_isInducing hf.isInducing"),
        ("w-space", "PointGames", "WSpace.of_inducing hf.isInducing"),
        ("embeds-in-w-group", "PointGames", "EmbedsInWGroup.of_embedding hf"),
        ("pytkeev", "DeltaPytkeevProperty", "PytkeevSpace.of_embedding hp hf"),
        ("reznichenko", "ReznichenkoMaps", "ReznichenkoSpace.of_isEmbedding hf hp"),
        ("zero-dimensional", "Connectedness", "zeroDimensionalSpace_of_isInducing hf.isInducing"),
        ("countable-spread", "CountableSpread", "countableSpread_of_embedding hf"),
        ("sequentially-discrete", "SeqDiscreteTransfers", "sequentiallyDiscreteSpace_of_isEmbedding hf"),
        ("hereditarily-lindelof", "FactorTransfers", "Factors.hereditarilyLindelof hf"),
        ("hereditarily-paracompact", "ExtensionTransfers", "PointExtension.paracompact hf"),
        ("unique-sequential-limits", "FactorTransfers", "Factors.uniqueLimits hf"),
        ("submetrizable", "FactorTransfers", "Factors.submetrizable hf"),
        ("sigma-locally-finite-base", "SigmaLocallyFiniteBase",
         "sigmaLocallyFiniteBase_of_isInducing hf.isInducing"),
        ("finite-cantor-bendixson-rank", "ExtensionTransfers", "PointExtension.rank_reflect hf"),
        ("weight-at-most-c", "ExtensionTransfers", "PointExtension.weight hf"),
        ("hereditarily-realcompact", "OrderExtra", "hereditaryRealcompact_of_embedding hf"),
        ("well-based", "RadialMore", "RadialMore.embedding hf"),
        ("semimetrizable", "Develop", "Develop.semi_embedding hf"),
        ("developable", "Develop", "Develop.embedding hf"),
    ):
        yield _embedding(p, p, base + module, "TopologyByExample." + term)
    for p, cls in (
        ("locally-countable", "LocallyCountableSpace"), ("locally-finite", "LocallyFiniteSpace"),
        ("locally-hausdorff", "LocallyHausdorffSpace"), ("locally-metrizable", "LocallyMetrizableSpace"),
    ):
        yield _embedding(p, p, base + "LocalProperties", f"TopologyByExample.{cls}.of_embedding hf")
    for p, cls in (
        ("countable-network", "CountableNetwork"), ("countable-k-network", "CountableKNetwork"),
        ("sigma-locally-finite-network", "SigmaLocallyFiniteNetwork"),
        ("sigma-locally-finite-k-network", "SigmaLocallyFiniteKNetwork"),
    ):
        yield _embedding(p, p, base + "Networks", f"TopologyByExample.{cls}.of_isInducing hf.isInducing")
    for p in ("countable-fan-tightness", "countable-strong-fan-tightness"):
        yield _embedding(p, p, base + "CpFan", "TopologyByExample.FanTightness.of_isEmbedding hf hp")
    for p in ("alpha-1", "alpha-1-5", "alpha-2", "alpha-3", "alpha-4"):
        yield _embedding(p, p, base + "AlphaProperties", "TopologyByExample.Alpha.of_embedding hf")

    yield _embedding("hereditarily-connected", "hereditarily-connected", base + "SmallClasses",
                     "⟨fun s ↦ hf.isInducing.isPreconnected_image.mp "
                     "(TopologyByExample.HereditarilyConnectedSpace.isPreconnected _)⟩")
    for p, module, first, second in (
        ("perfectly-normal-t1", "GDelta", "perfectlyNormalSpace", "t1Space"),
        ("regular-hausdorff", "Regular", "regularSpace", "t2Space"),
        ("tychonoff-space", "CompletelyRegular", "completelyRegularSpace", "t2Space"),
        ("completely-normal-hausdorff", "Regular", "completelyNormalSpace", "t2Space"),
    ):
        yield _embedding(p, p, "Mathlib.Topology.Separation." + module,
                         "by haveI := hp.1; haveI := hp.2; "
                         f"exact ⟨hf.isInducing.{first}, hf.{second}⟩")
    yield _embedding("normal-hausdorff", "normal-hausdorff", "Mathlib.Topology.Separation.Regular",
                     "by haveI := hp.1; haveI := hp.2; exact ⟨hf.normalSpace, hf.isEmbedding.t2Space⟩",
                     image="closed")
    yield _embedding("moore-space", "moore-space", base + "Develop",
                     "by haveI := hp.out.1.1; haveI := hp.out.1.2; haveI := hp.out.2; "
                     "exact ⟨⟨hf.isInducing.regularSpace, hf.t2Space⟩, TopologyByExample.Develop.embedding hf⟩")
    for p, cls in (
        ("aleph-zero-space", "CountableKNetwork"),
        ("aleph-space", "SigmaLocallyFiniteKNetwork"),
        ("sigma-space", "SigmaLocallyFiniteNetwork"),
    ):
        yield _embedding(p, p, base + "Networks",
                         "by haveI := hp.1.1; haveI := hp.1.2; haveI := hp.2; "
                         "exact ⟨⟨hf.isInducing.regularSpace, hf.t2Space⟩, "
                         f"TopologyByExample.{cls}.of_isInducing hf.isInducing⟩")

    ns = "TopologyByExample.Subspaces."
    for p, term in (
        ("finitely-many-open-sets", "finiteOpens hf.isInducing"), ("t-d", "td hf"),
        ("gdelta-points", "gdeltaPoints hf hp"), ("gdelta-diagonal", "gdeltaDiagonal hf hp"),
        ("countable-sets-closed", "countableSetsClosed hf"),
        ("functionally-hausdorff", "functionallyHausdorff hf"),
        ("separable-compression", "separableCompression hf"),
    ):
        yield _embedding(p, p, base + "Subspaces.Separation", ns + term)
    for p, name in (
        ("kc-space", "kc"), ("kc-square", "kcSquare"), ("weak-hausdorff", "weakHausdorff"),
        ("k1-hausdorff", "kOneHausdorff"), ("k2-hausdorff", "kTwoHausdorff"),
    ):
        yield _embedding(p, p, base + "Subspaces.CompactTests", ns + name + " hf")
    for p, name in (
        ("hemicompact", "hemicompact"), ("k1-space", "kOne"), ("k2-space", "kTwo"),
        ("k3-space", "kThree"), ("k-omega-1-space", "kOmega"), ("k-omega-3-space", "kOmega"),
    ):
        yield _embedding(p, p, base + "Subspaces.CompactTests", ns + name + " hf", image="closed")

    for p, name in (
        ("ultraconnected", "ultraconnected"), ("ultranormal", "ultranormal"),
        ("weakly-infinite-dimensional", "weaklyInfiniteDimensional"),
    ):
        yield _embedding(p, p, base + "Subspaces.Closed", ns + name + " hf", image="closed")
    for p, name in (
        ("meta-lindelof", "metaLindelof"), ("para-lindelof", "paraLindelof"),
        ("strongly-paracompact", "stronglyParacompact"), ("ultraparacompact", "ultraparacompact"),
        ("subparacompact", "subparacompact"), ("submetacompact", "submetacompact"),
        ("shrinking", "shrinking"),
    ):
        yield _embedding(p, p, base + "Subspaces.Refinements", ns + name + " hf hp", image="closed")
    for p, name in (
        ("quasi-sober", "quasiSober"), ("sober", "sober"), ("compact-open-basis", "compactOpenBasis"),
        ("sequential", "sequential"), ("weakly-first-countable", "weaklyFirstCountable"),
        ("symmetrizable", "symmetrizable"), ("pseudoradial", "pseudoradial"),
    ):
        yield _embedding(p, p, base + "Subspaces.LocallyClosed", ns + name + " hf hlocally_closed",
                         image="locally-closed")
    for p, name in (("core-compact", "coreCompact"), ("coherent", "coherent"),
                    ("d-space", "dSpace"), ("well-filtered", "wellFiltered")):
        yield _embedding(p, p, base + "Subspaces.Saturation", ns + name + " hf hlocally_closed",
                         image="locally-closed")
    yield _embedding("omega-bounded", "omega-bounded", base + "Subspaces.Closed",
                     ns + "omegaBounded hf hp", image="closed")
    for p, name in (("dim-at-most-one", "dimAtMostOneSpace"), ("finite-dimensional", "finiteDimensionalSpace")):
        yield _embedding(p, p, base + "PolishSpacesBrouwerDim",
                         f"TopologyByExample.PolishSpaces.{name}_of_isClosedEmbedding hf", image="closed")

    for p, module, method in (
        ("countably-compact", "Compactness", "countablyCompactSpace"),
        ("locally-relatively-compact", "CompactnessVariants", "locallyRelativelyCompactSpace"),
        ("metacompact", "Metacompactness", "metacompactSpace"),
        ("countably-metacompact", "Metacompactness", "countablyMetacompactSpace"),
        ("countably-paracompact", "Paracompactness", "countablyParacompactSpace"),
    ):
        yield _embedding(p, p, base + module, "hf." + method, image="closed")
    for p, module, term in (
        ("realcompact", "SparseTwin085", "RealcompactSpace.of_closedEmbedding hf"),
        ("cech-complete", "CompleteProperties", "CechCompleteSpace.of_closedEmbedding hf"),
        ("dieudonne-complete", "DowkerTransfers", "DieudonneCompleteSpace.of_closedEmbedding hf"),
        ("van-douwen-d-space", "DowkerTransfers", "VanDouwenDSpace.of_closedEmbedding hp hf"),
        ("proximal", "PointGames", "ProximalSpace.of_closedEmbedding hf"),
        ("countable-extent", "TinyBundle026", "countableExtent_of_isClosedEmbedding hf hp"),
        ("collectionwise-hausdorff", "ArtinianProductClosed", "CollectionwiseHausdorffSpace.of_closedEmbedding hf"),
        ("collectionwise-normal", "Collectionwise", "collectionwise_of_closedEmbedding hf"),
        ("strongly-collectionwise-normal", "DiagonalRoots", "DiagonalRoots.of_closedEmbedding hf"),
        ("pseudonormal", "SeparationMore", "PseudonormalSpace.of_isClosedEmbedding hf"),
        ("k-analytic", "CompactlyAnalyticGroupable", "CompactlyAnalytic.of_isClosedEmbedding hp hf"),
        ("omega-choose-groupable", "GroupableClosedSubspaces",
         "SelectionPrinciples.OmegaChooseGroupable.of_isClosedEmbedding hp hf"),
    ):
        yield _embedding(p, p, base + module, "TopologyByExample." + term, image="closed")
    yield _embedding("limit-point-compact", "limit-point-compact", base + "ExtensionTransfers",
                     "fun s hs ↦ TopologyByExample.PointExtension.acc hf (S := s) "
                     "(hp _ (hs.image hf.injective.injOn))", image="closed")
    for p, module, term in (
        ("hyperconnected", "Mathlib.Topology.Irreducible", "hf.preirreducibleSpace"),
        ("baire", "Mathlib.Topology.Baire.Lemmas", "hf.baireSpace"),
        ("locally-path-connected", "Mathlib.Topology.Connected.LocallyPathConnected",
         "hf.locallyPathConnectedSpace"),
        ("semiregular", base + "SeparationVariants", "TopologyByExample.SemiregularSpace.of_isOpenEmbedding hf"),
        ("extremally-disconnected", base + "Disconnectedness",
         "TopologyByExample.ExtremallyDisconnected.of_isOpenEmbedding hf"),
        ("locally-injectively-path-connected", base + "TinyBundle028",
         "TopologyByExample.locallyInjectivelyPathConnectedSpace_of_isOpenEmbedding hf"),
        ("density-at-most-c", base + "Subspaces.Traces", "(" + ns + "density_open hf).trans hp"),
    ):
        yield _embedding(p, p, module, term, image="open")
    for p, term in (
        ("locally-orderable", "locallyOrderable hf"),
        ("locally-arc-connected", "locallyArcConnected hf"),
        ("locally-contractible", "locallyContractible hf hp"),
        ("locally-simply-connected", "locallySimplyConnected hf hp"),
        ("locally-euclidean", "variableDimension hf hp"),
        ("locally-euclidean-half-space", "variableDimension hf hp"),
    ):
        yield _embedding(p, p, base + "Subspaces.Charts", ns + term, image="open")
    models = "TopologyByExample.LocalModels."
    for p in ("locally-n-euclidean", "locally-n-euclidean-half-space"):
        yield _embedding(p, p, base + "EuclideanCharts", models + "fixed_of_isOpenEmbedding hf hp",
                         image="open")
    for p in ("locally-one-euclidean", "locally-half-line"):
        yield _embedding(p, p, base + "EuclideanCharts",
                         f"⟨fun x ↦ {models}At.pull hf (hp.out (f x))⟩", image="open")
    for p, name in (("b-space", "bSpace"), ("c-space", "cSpace"),
                    ("strongly-choquet", "stronglyChoquet")):
        yield _embedding(p, p, base + "Subspaces.Open", ns + name + " hf", image="open")
    for p, name in (("countable-pi-weight", "piWeight"), ("countable-pi-character", "piCharacter"),
                    ("semi-hausdorff", "semiHausdorff")):
        yield _embedding(p, p, base + "Subspaces.Traces", ns + name + "_open hf", image="open")
    for p, term in (
        ("countable-pi-weight", "piWeight_dense hf hdense"),
        ("semiregular", "semiregular_dense hf hdense"),
        ("semi-hausdorff", "semiHausdorff_dense hf hdense"),
        ("countable-chain-condition", "ccc_dense hf hdense hp"),
    ):
        yield _embedding(p, p, base + "Subspaces.Traces", ns + term, image="dense")
    for p, name in (
        ("weakly-lindelof", "weaklyLindelof"),
        ("pseudocompact", "pseudocompact"),
        ("cozero-complemented", "cozeroComplemented"),
        ("connected-quasicomponents", "quasicomponents"),
        ("strongly-zero-dimensional", "stronglyZeroDimensional"),
        ("basically-disconnected", "basicallyDisconnected"),
        ("zero-set-f-space", "zeroSetFSpace"),
        ("f-space", "fSpace"),
    ):
        yield _embedding(p, p, base + "Subspaces.Clopen", ns + name + " hf_o hf", image="closed open")
    for p, name in (("lc", "lc"), ("lc-one", "lcOne")):
        yield _embedding(p, p, base + "Subspaces.Neighbourhoods", ns + name + " hf hp", image="open")
    for p, term in (
        ("weakly-locally-contractible", "weakLocalContractible hf_o hf hp"),
        ("weakly-locally-simply-connected", "weakLocalSimple hf_o hf hp"),
        ("semilocally-contractible", "semiContractible hf_o hf hp"),
        ("semilocally-simply-connected", "semiSimple hf_o hf hp"),
        ("open-components", "openComponents hf_o hf hp"),
        ("open-path-components", "openPathComponents hf_o hf hp"),
        ("closed-retracts", "closedRetracts hf_o hf"),
    ):
        yield _embedding(p, p, base + "Subspaces.Neighbourhoods", ns + term, image="closed open")

    selection = base + "Subspaces.Selection"
    games = "TopologyByExample.CoverGames."
    for p in ("omega-lindelof", "k-lindelof"):
        yield _embedding(p, p, selection, games + "CountableSubcover.of_closedEmbedding hf hp",
                         image="closed")
    for p in (
        "menger", "rothberger", "omega-menger", "omega-rothberger", "k-menger", "k-rothberger",
        "markov-menger", "markov-rothberger", "2-markov-menger", "strategically-menger",
        "strategically-rothberger", "markov-k-menger", "markov-k-rothberger",
        "strategically-k-menger", "strategically-k-rothberger",
    ):
        yield _embedding(p, p, selection, games + "Wins.of_closedEmbedding hf hp", image="closed")
    yield _embedding("sigma-relatively-compact", "sigma-relatively-compact", selection,
                     f"{games}sigmaRelative_of_markov ({games}Wins.of_closedEmbedding hf "
                     f"{games}markov_of_sigmaRelative)", image="closed")


def _subspace_transfers():
    base = "TopologyByExample.Theorems."
    for p, module, term in (
        ("empty-space-property", "", "⟨fun y ↦ hp.false (f y)⟩"),
        ("subsingleton", "", "hf.injective.subsingleton"),
        ("frechet-urysohn", "Mathlib.Topology.Sequences", "hf.isInducing.frechetUrysohnSpace"),
        ("pseudometrizable", "Mathlib.Topology.Metrizable.Basic",
         "hf.isInducing.pseudoMetrizableSpace"),
        ("go-space", base + "OrderExtra", "TopologyByExample.generalizedOrdered_of_embedding hf"),
        ("punctiform", base + "EmbeddingHeredity",
         "TopologyByExample.punctiformSpace_of_injective hf.injective hf.continuous"),
        ("totally-path-disconnected", base + "EmbeddingHeredity",
         "TopologyByExample.totallyPathDisconnectedSpace_of_injective hf.injective hf.continuous"),
        ("has-countable-dispersion-set", base + "EmbeddingHeredity",
         "TopologyByExample.hasCountableDispersionSet_of_injective hf.injective hf.continuous"),
        ("embeddable-in-real-line", base + "EmbeddingHeredity",
         "TopologyByExample.embeddableInRealLine_of_isEmbedding hf"),
    ):
        yield _embedding(p, p, module, term)
    for p, module, term in (
        ("weakly-locally-compact", "Compactness.LocallyCompact", "hf.weaklyLocallyCompactSpace"),
        ("completely-metrizable", "Metrizable.CompletelyMetrizable", "hf.IsCompletelyMetrizableSpace"),
        ("polish", "MetricSpace.Polish",
         "by haveI := hp.1; haveI := hp.2; haveI := hf.polishSpace; "
         "exact ⟨inferInstance, inferInstance⟩"),
    ):
        yield _embedding(p, p, "Mathlib.Topology." + module, term, image="closed")
    yield _embedding("locally-compact", "locally-compact", "Mathlib.Topology.Compactness.LocallyCompact",
                     "hf.isInducing.locallyCompactSpace hlocally_closed", image="locally-closed")

    modules = base + "Subspaces."
    ns = "TopologyByExample.Subspaces."
    yield _embedding("countable-pi-character", "countable-pi-character", modules + "PiBases",
                     ns + "piCharacter_of_dense hf hdense", image="dense")
    yield _embedding("r1", "countable-pi-character", modules + "PiBases",
                     "(TopologyByExample.CountablePiCharacter.congr hf.toHomeomorph).mpr "
                     "(TopologyByExample.Subspaces.piCharacter_of_compactClosure hcompact_closure)",
                     image="compact-closure", guards=(("target", "countable-tightness", True),))
    yield _embedding("proximal", "countably-paracompact", modules + "Proximal",
                     ns + "countablyParacompact_of_proximal_countableExtent hf hg1",
                     guards=(("source", "t1", True), ("source", "countable-extent", True)))
    yield _embedding("corson-compact", "countably-paracompact", modules + "Scattered",
                     ns + "countablyParacompact_of_scattered_corson hf",
                     guards=(("target", "scattered", True), ("source", "normal", True)))
    yield _embedding("corson-compact", "countably-paracompact", modules + "Scattered",
                     ns + "countablyParacompact_of_locallyCompact_scattered hf",
                     guards=(("source", "scattered", True), ("source", "locally-compact", True),
                             ("source", "normal", True)))
    for premise, conclusion, module, term in (
        ("corson-compact", "meta-lindelof", "Compacta", "metaLindelof_of_corson hf"),
        ("corson-compact", "van-douwen-d-space", "CorsonKernel", "dSpace_of_corsonCompact hf"),
        ("symmetrizable", "van-douwen-d-space", "Symmetric", "dSpace_of_symmetrizable hf"),
        ("biconnected", "well-filtered", "Dispersion", "wellFiltered_of_biconnected hf"),
        ("has-dispersion-point", "quasi-sober", "Dispersion", "quasiSober_of_dispersion hf"),
        ("cut-point-space", "d-space", "Cuts", "dSpace_of_cutPoint hf"),
        ("cw-complex", "weakly-infinite-dimensional", "CWDimension",
         "weaklyInfiniteDimensional_of_cw hf"),
        ("ordinal-space", "cozero-complemented", "OrdinalCozero", "cozeroComplemented_of_ordinal hf"),
        ("ordinal-space", "linearly-orderable", "OrdinalOrder", "linearlyOrderable_of_ordinal hf"),
    ):
        yield _embedding(premise, conclusion, modules + module, ns + term)
    for p, stem, guard, term in (
        ("corson-compact", "corson", "separable", "metrizable_of_corson_separable hf"),
        ("eberlein-compact", "eberlein", "countable-chain-condition", "metrizable_of_eberlein_ccc hf hg0"),
    ):
        yield _embedding(p, p, modules + "Compacta", ns + stem + "_of_compact hf",
                         guards=(("source", "compact", True),))
        for conclusion, proj in (("metrizable", ".1"), ("second-countable", ".2")):
            yield _embedding(p, conclusion, modules + "Compacta", f"({ns}{term}){proj}",
                             guards=(("source", guard, True),))
    yield _embedding("biconnected", "biconnected", modules + "Biconnected",
                     ns + "biconnected_of_preconnected hf", guards=(("source", "connected", True),))
    yield _embedding("has-dispersion-point", "has-dispersion-point", modules + "Dispersion",
                     "by have := not_isEmpty_iff.mp hg1; exact " + ns + "dispersion_of_connected hf",
                     guards=(("source", "connected", True), ("source", "empty-space-property", False)))
    for p, proj in (
        ("abelian-fundamental-group", "1"), ("finite-fundamental-group", "2.1"),
        ("finitely-generated-fundamental-group", "2.2.1"),
        ("torsion-free-fundamental-group", "2.2.2.1"), ("aspherical", "2.2.2.2.1"),
        ("semilocally-simply-connected", "2.2.2.2.2.1"),
        ("trivial-first-homology", "2.2.2.2.2.2.1"), ("torsion-free-homology", "2.2.2.2.2.2.2"),
    ):
        yield _embedding("biconnected", p, modules + "Biconnected",
                         f"({ns}homotopyProperties_of_biconnected hf).{proj}")
    for p, term in (("aspherical", "aspherical"), ("semilocally-simply-connected", "semiSimple"),
                    ("torsion-free-fundamental-group", "torsionFreeFundamentalGroup"),
                    ("torsion-free-homology", "torsionFreeHomology")):
        yield _embedding("locally-orderable", p, modules + "LocalOrder",
                         ns + term + "_of_locallyOrderable hf")
    yield _embedding("locally-orderable", "locally-orderable", modules + "LocalOrder",
                     ns + "locallyOrderable_of_locallyConnected hf",
                     guards=(("source", "locally-connected", True),))


def _point_transfers():
    """Existence of points and subsets, plus tests on a dense image."""
    modules = "TopologyByExample.Theorems.Subspaces."
    ns = "TopologyByExample.Subspaces."
    for p, term in (
        ("nondegenerate", "hf.injective.nontrivial"),
        ("at-least-three-points", "hp.trans (Cardinal.mk_le_of_injective hf.injective)"),
        ("at-least-four-points", "hp.trans (Cardinal.mk_le_of_injective hf.injective)"),
    ):
        yield _embedding(p, p, "", term, forward=True)
    for p, image, term in (
        ("has-nontrivial-convergent-sequence", "", "sequence_up hf"),
        ("contains-beta-nat", "", "betaNat_up hf"),
        ("has-isolated-point", "open", "isolated_open hf"),
        ("has-closed-point", "closed", "closedPoint_closed hf"),
        ("closed-discrete-continuum", "closed", "closedDiscrete hf hp"),
    ):
        yield _embedding(p, p, modules + "Points", ns + term, image=image, forward=True)
    isolated = "has-isolated-point"
    yield _embedding(isolated, isolated, modules + "Points", ns + "isolated_dense hf hdense",
                     image="dense")
    yield _embedding(isolated, isolated, modules + "Points", ns + "isolated_of_dense hf hdense",
                     image="dense", guards=(("target", "t1", True),), forward=True)
    yield _embedding("scattered", isolated, modules + "Points",
                     ns + "isolated_of_scattered hf hnot_nowhere_dense", image="~nowhere-dense")
    yield _embedding("discrete", isolated, modules + "Points",
                     ns + "isolated_of_locallyClosed hf hlocally_closed hnot_nowhere_dense",
                     image="locally-closed ~nowhere-dense", forward=True)
    for p, image, term in (
        ("has-generic-point", "open", "generic_open hf hg0"),
        ("has-focal-point", "closed", "focal_closed hf hg0"),
    ):
        yield _embedding(p, p, modules + "Points", ns + term, image=image,
                         guards=(("source", "empty-space-property", False),))
    yield _embedding("almost-discrete", "almost-discrete", modules + "Points",
                     ns + "almostDiscrete hf hg0", guards=(("source", "discrete", False),))
    for p, module, term in (
        ("separable", "Mathlib.Topology.Bases", "hdense.separableSpace hf.continuous"),
        ("connected", "Mathlib.Topology.Connected.Basic", "hdense.preconnectedSpace hf.continuous"),
        ("density-at-most-c", "TopologyByExample.Cardinals.MapMonotonicity",
         "(TopologyByExample.Cardinals.density_le_of_denseRange hf.continuous hdense).trans hp"),
    ):
        yield _embedding(p, p, module, term, image="dense", forward=True)
    for p, term in (
        ("hyperconnected", "hyperconnected_of_dense hf.continuous hdense"),
        ("countable-chain-condition", "ccc_of_dense hf.continuous hdense hp"),
        ("has-generic-point", "generic_of_dense hf.continuous hdense"),
        ("strongly-connected", "stronglyConnected_of_dense hf.continuous hdense"),
        ("pseudocompact", "pseudocompact_of_dense hf.continuous hdense"),
        ("weakly-lindelof", "weaklyLindelof_of_dense hf.continuous hdense"),
        ("baire", "baire_of_dense hf hdense"),
        ("second-category", "secondCategory_of_dense hf hdense hp"),
    ):
        yield _embedding(p, p, modules + "Dense", ns + term, image="dense", forward=True)
    yield _embedding("countable-pi-weight", "countable-pi-weight", modules + "PiBases",
                     ns + "piWeight_of_dense hf hdense", image="dense",
                     guards=(("target", "semiregular", True),), forward=True)


# Rules under embeddings (target to source unless embedding_forward)
# and continuous surjections (source to target).
# Only properties present in the loaded `Content` are emitted by the KB compiler.
RELATIONAL_TRANSFERS: tuple[dict[str, Any], ...] = (
    *_subspace_transfers(),
    *_restriction_transfers(),
    *_point_transfers(),
    # The generic image theorem quantifies over the target property.
    *(
        {
            "id": f"continuous-image-{prop}",
            "relation": "surjects",
            "map_quals": _mq(),
            "premise_prop": prop,
            "conclusion_prop": prop,
            "lean_term": "TopologyByExample.Projectively.image hp hf hsurj",
            "lean_module": "TopologyByExample.Theorems.ProjectiveProperties",
        }
        for prop in (
            "projectively-sigma-compact",
            "projectively-menger",
            "projectively-rothberger",
            "projectively-hurewicz",
            "projectively-gamma",
        )
    ),
    # Specialize the two generic star-image theorems at each selection size.
    *(
        {
            "id": f"continuous-image-{prop}",
            "relation": "surjects",
            "map_quals": _mq(),
            "premise_prop": prop,
            "conclusion_prop": prop,
            "lean_term": f"TopologyByExample.StarCover.{form}.image (b := .{size}) hp hf hsurj",
            "lean_module": "TopologyByExample.Theorems.StarCoverImages",
        }
        for prop, form, size in (
            ("star-compact", "FamilyStar", "finite"),
            ("star-lindelof", "FamilyStar", "countable"),
            ("strongly-star-compact", "PointStar", "finite"),
            ("strongly-star-lindelof", "PointStar", "countable"),
        )
    ),
    {
        "id": "continuous-image-alster",
        "relation": "surjects",
        "map_quals": _mq(),
        "premise_prop": "alster",
        "conclusion_prop": "alster",
        "lean_term": "TopologyByExample.Alster.image hp hf hsurj",
        "lean_module": "TopologyByExample.Theorems.AlsterMaps",
    },
    # Pull a basis back, retaining the multiplicity bound on each layer.
    *(
        {
            "id": f"hereditary-{prop}",
            "relation": "embeds",
            "embed_quals": _eq(),
            "premise_prop": prop,
            "conclusion_prop": prop,
            "lean_term": (
                f"TopologyByExample.BasisMultiplicity.{equiv}.mpr "
                "(TopologyByExample.BasisMultiplicity.HasBase.of_isInducing hf.isInducing "
                f"(TopologyByExample.BasisMultiplicity.{equiv}.mp hp))"
            ),
            "lean_module": "TopologyByExample.Theorems.BasisMultiplicityDiscrete",
        }
        for prop, equiv in (
            ("point-countable-base", "pointCountable"),
            ("point-finite-base", "pointFinite"),
            ("locally-countable-base", "locallyCountable"),
            ("locally-finite-base", "locallyFinite"),
            ("sigma-locally-countable-base", "sigmaLocallyCountable"),
            ("sigma-locally-finite-base", "sigmaLocallyFinite"),
            ("sigma-point-finite-base", "sigmaPointFinite"),
            ("sigma-disjoint-base", "sigmaDisjoint"),
            ("sigma-discrete-base", "sigmaDiscrete"),
        )
    ),
    # --- Hereditary (bare embedding X ↪ Y: P(Y) -> P(X)) ---
    {
        "id": "hereditary-t0",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "t0",
        "conclusion_prop": "t0",
        "lean_term": "hf.t0Space",
        "lean_module": "Mathlib.Topology.Separation.Basic",
    },
    {
        "id": "hereditary-t-half",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "t-half",
        "conclusion_prop": "t-half",
        "lean_term": "TopologyByExample.THalfSpace.of_injective hf.injective hf.continuous hp",
        "lean_module": "TopologyByExample.Theorems.DenseSets",
    },
    {
        "id": "open-hereditary-resolvable",
        "relation": "embeds",
        "embed_quals": _eq(open_=True),
        "premise_prop": "resolvable",
        "conclusion_prop": "resolvable",
        "lean_term": "TopologyByExample.ResolvableSpace.of_isOpenMap hf.isOpenMap hp",
        "lean_module": "TopologyByExample.Theorems.DenseSets",
    },
    {
        "id": "open-image-dense-isolated",
        "relation": "surjects",
        "map_quals": _mq(open_=True),
        "premise_prop": "dense-isolated-points",
        "conclusion_prop": "dense-isolated-points",
        "lean_term": "TopologyByExample.DenseIsolatedPoints.map hf hopen hsurj.denseRange hp",
        "lean_module": "TopologyByExample.Theorems.DenseSets",
    },
    {
        "id": "dense-hereditary-quasi-regular",
        "relation": "embeds",
        "embed_quals": _eq(dense=True),
        "premise_prop": "quasi-regular",
        "conclusion_prop": "quasi-regular",
        "lean_term": "TopologyByExample.QuasiRegularSpace.of_denseEmbedding hp hf.toIsInducing hdense",
        "lean_module": "TopologyByExample.Theorems.QuasiRegular",
    },
    {
        "id": "surjection-feebly-compact",
        "relation": "surjects",
        "map_quals": _mq(),
        "premise_prop": "feebly-compact",
        "conclusion_prop": "feebly-compact",
        "lean_term": "TopologyByExample.FeeblyCompactSpace.dense_image hp hf hsurj.denseRange",
        "lean_module": "TopologyByExample.Theorems.FeebleCompactness",
    },
    {
        "id": "hereditary-t1",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "t1",
        "conclusion_prop": "t1",
        "lean_term": "hf.t1Space",
        "lean_module": "Mathlib.Topology.Separation.Basic",
    },
    {
        "id": "hereditary-t2",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "t2",
        "conclusion_prop": "t2",
        "lean_term": "hf.t2Space",
        "lean_module": "Mathlib.Topology.Separation.Hausdorff",
    },
    {
        "id": "hereditary-r0",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "r0",
        "conclusion_prop": "r0",
        "lean_term": "hf.r0Space",
        "lean_module": "Mathlib.Topology.Separation.Basic",
    },
    {
        "id": "hereditary-r1",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "r1",
        "conclusion_prop": "r1",
        "lean_term": "hf.r1Space",
        "lean_module": "Mathlib.Topology.Separation.Basic",
    },
    {
        "id": "hereditary-regular",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "regular",
        "conclusion_prop": "regular",
        "lean_term": "hf.regularSpace",
        "lean_module": "Mathlib.Topology.Separation.Regular",
    },
    {
        "id": "hereditary-completely-regular",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "completely-regular",
        "conclusion_prop": "completely-regular",
        "lean_term": "hf.completelyRegularSpace",
        "lean_module": "TopologyByExample.Theorems.Separation",
    },
    {
        "id": "hereditary-metrizable",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "metrizable",
        "conclusion_prop": "metrizable",
        "lean_term": "hf.metrizableSpace",
        "lean_module": "Mathlib.Topology.Metrizable.Basic",
    },
    {
        "id": "hereditary-first-countable",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "first-countable",
        "conclusion_prop": "first-countable",
        "lean_term": "hf.isInducing.firstCountableTopology",
        "lean_module": "Mathlib.Topology.Bases",
    },
    {
        "id": "hereditary-second-countable",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "second-countable",
        "conclusion_prop": "second-countable",
        "lean_term": "hf.secondCountableTopology",
        "lean_module": "Mathlib.Topology.Bases",
    },
    {
        "id": "hereditary-discrete",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "discrete",
        "conclusion_prop": "discrete",
        "lean_term": "hf.discreteTopology",
        "lean_module": "Mathlib.Topology.Order",
    },
    {
        "id": "hereditary-indiscrete",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "indiscrete",
        "conclusion_prop": "indiscrete",
        "lean_term": "hf.indiscreteTopology",
        "lean_module": "TopologyByExample.Theorems.Separation",
    },
    {
        "id": "hereditary-countable",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "countable",
        "conclusion_prop": "countable",
        "lean_term": "hf.injective.countable",
        "lean_module": "Mathlib.Basic.Countable.Defs",
    },
    {
        "id": "hereditary-finite",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "finite",
        "conclusion_prop": "finite",
        "lean_term": "Finite.of_injective f hf.injective",
        "lean_module": "Mathlib.Basic.Finite.Defs",
    },
    {
        "id": "hereditary-totally-disconnected",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "totally-disconnected",
        "conclusion_prop": "totally-disconnected",
        "lean_term": "⟨fun s _ hs x hx y hy => hf.injective ((TotallyDisconnectedSpace.isTotallyDisconnected_univ (f '' s) (Set.subset_univ _) (hs.image f hf.continuous.continuousOn)) ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)⟩",
        "lean_module": "Mathlib.Topology.Connected.TotallyDisconnected",
    },
    {
        "id": "hereditary-totally-separated",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "totally-separated",
        "conclusion_prop": "totally-separated",
        "lean_term": "⟨fun x _ y _ hxy => by obtain ⟨u, v, hu, hv, hxu, hyv, huniv, hdisj⟩ := TotallySeparatedSpace.isTotallySeparated_univ (Set.mem_univ (f x)) (Set.mem_univ (f y)) (fun h => hxy (hf.injective h)); exact ⟨f ⁻¹' u, f ⁻¹' v, hu.preimage hf.continuous, hv.preimage hf.continuous, hxu, hyv, fun z _ => huniv (Set.mem_univ (f z)), hdisj.preimage f⟩⟩",
        "lean_module": "Mathlib.Topology.Connected.TotallyDisconnected",
    },
    {
        "id": "hereditary-completely-normal",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "completely-normal",
        "conclusion_prop": "completely-normal",
        "lean_term": "TopologyByExample.CompactHausdorff.completelyNormal_of_isEmbedding hf",
        "lean_module": "TopologyByExample.Theorems.CompactHausdorffDyadicTheorems",
    },
    {
        "id": "hereditary-countable-tightness",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "countable-tightness",
        "conclusion_prop": "countable-tightness",
        "lean_term": "TopologyByExample.CompactHausdorff.countablyTight_of_isEmbedding hf",
        "lean_module": "TopologyByExample.Theorems.CompactHausdorffDyadicTheorems",
    },
    {
        "id": "hereditary-radial",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "radial",
        "conclusion_prop": "radial",
        "lean_term": "TopologyByExample.CompactHausdorff.radial_of_isEmbedding hf",
        "lean_module": "TopologyByExample.Theorems.CompactHausdorffDyadicTheorems",
    },
    {
        "id": "hereditary-scattered",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "scattered",
        "conclusion_prop": "scattered",
        "lean_term": "TopologyByExample.CompactHausdorff.scattered_of_isEmbedding hf",
        "lean_module": "TopologyByExample.Theorems.CompactHausdorffDyadicTheorems",
    },
    {
        "id": "hereditary-hereditarily-separable",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "hereditarily-separable",
        "conclusion_prop": "hereditarily-separable",
        "lean_term": "TopologyByExample.MapConsequences.hereditarySeparable hf hp",
        "lean_module": "TopologyByExample.Theorems.MapConsequences",
    },
    {
        "id": "hereditary-anticompact",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "anticompact",
        "conclusion_prop": "anticompact",
        "lean_term": "TopologyByExample.MapConsequences.anticompactOfInjection hf.continuous hf.injective hp",
        "lean_module": "TopologyByExample.Theorems.MapConsequences",
    },
    {
        "id": "hereditary-cardinality-less-than-c",
        "relation": "embeds",
        "embed_quals": _eq(),
        "premise_prop": "cardinality-less-than-c",
        "conclusion_prop": "cardinality-less-than-c",
        "lean_term": "TopologyByExample.MapConsequences.smallOfInjective hf.injective hp",
        "lean_module": "TopologyByExample.Theorems.MapConsequences",
    },
    # --- Closed-hereditary (`embeds closed`: P(Y) -> P(X)) ---
    {
        "id": "closed-hereditary-compact",
        "relation": "embeds",
        "embed_quals": _eq(closed=True),
        "premise_prop": "compact",
        "conclusion_prop": "compact",
        "lean_term": "hf.compactSpace",
        "lean_module": "Mathlib.Topology.Compactness.Compact",
    },
    {
        "id": "closed-hereditary-lindelof",
        "relation": "embeds",
        "embed_quals": _eq(closed=True),
        "premise_prop": "lindelof",
        "conclusion_prop": "lindelof",
        "lean_term": "hf.LindelofSpace",
        "lean_module": "Mathlib.Topology.Compactness.Lindelof",
    },
    {
        "id": "closed-hereditary-normal",
        "relation": "embeds",
        "embed_quals": _eq(closed=True),
        "premise_prop": "normal",
        "conclusion_prop": "normal",
        "lean_term": "hf.normalSpace",
        "lean_module": "Mathlib.Topology.Separation.Regular",
    },
    {
        "id": "closed-hereditary-sequentially-compact",
        "relation": "embeds",
        "embed_quals": _eq(closed=True),
        "premise_prop": "sequentially-compact",
        "conclusion_prop": "sequentially-compact",
        "lean_term": "hf.seqCompactSpace",
        "lean_module": "TopologyByExample.Theorems.Compactness",
    },
    {
        "id": "closed-hereditary-paracompact",
        "relation": "embeds",
        "embed_quals": _eq(closed=True),
        "premise_prop": "paracompact",
        "conclusion_prop": "paracompact",
        "lean_term": "hf.paracompactSpace",
        "lean_module": "Mathlib.Topology.Compactness.Paracompact",
    },
    {
        "id": "closed-hereditary-sigma-compact",
        "relation": "embeds",
        "embed_quals": _eq(closed=True),
        "premise_prop": "sigma-compact",
        "conclusion_prop": "sigma-compact",
        "lean_term": "hf.sigmaCompactSpace",
        "lean_module": "Mathlib.Topology.Compactness.SigmaCompact",
    },
    # --- Open-hereditary (`embeds open`: P(Y) -> P(X)) ---
    {
        "id": "open-hereditary-locally-connected",
        "relation": "embeds",
        "embed_quals": _eq(open_=True),
        "premise_prop": "locally-connected",
        "conclusion_prop": "locally-connected",
        "lean_term": "hf.locallyConnectedSpace",
        "lean_module": "Mathlib.Topology.Connected.LocallyConnected",
    },
    {
        "id": "open-hereditary-separable",
        "relation": "embeds",
        "embed_quals": _eq(open_=True),
        "premise_prop": "separable",
        "conclusion_prop": "separable",
        "lean_term": "hf.separableSpace",
        "lean_module": "Mathlib.Topology.Bases",
    },
    {
        "id": "open-hereditary-ccc",
        "relation": "embeds",
        "embed_quals": _eq(open_=True),
        "premise_prop": "countable-chain-condition",
        "conclusion_prop": "countable-chain-condition",
        "lean_term": "TopologyByExample.ccc_of_isOpenEmbedding hf hp",
        "lean_module": "TopologyByExample.Theorems.CountableChainCondition",
    },
    # --- Continuous image preserved (`surjects`: P(X) -> P(Y)) ---
    {
        "id": "image-compact",
        "relation": "surjects",
        "map_quals": _mq(),
        "premise_prop": "compact",
        "conclusion_prop": "compact",
        "lean_term": "hsurj.compactSpace hf",
        "lean_module": "Mathlib.Topology.Compactness.Compact",
    },
    {
        "id": "image-connected",
        "relation": "surjects",
        "map_quals": _mq(),
        "premise_prop": "connected",
        "conclusion_prop": "connected",
        "lean_term": "⟨by rw [← hsurj.range_eq]; exact isPreconnected_range hf⟩",
        "lean_module": "Mathlib.Topology.Connected.Basic",
    },
    {
        "id": "image-path-connected",
        "relation": "surjects",
        "map_quals": _mq(),
        "premise_prop": "path-connected",
        "conclusion_prop": "path-connected",
        "lean_term": "⟨fun x y => by obtain ⟨a, rfl⟩ := hsurj x; obtain ⟨b, rfl⟩ := hsurj y; exact (hp.joined a b).map hf⟩",
        "lean_module": "Mathlib.Topology.Connected.PathConnected",
    },
    {
        "id": "image-separable",
        "relation": "surjects",
        "map_quals": _mq(),
        "premise_prop": "separable",
        "conclusion_prop": "separable",
        "lean_term": "hsurj.denseRange.separableSpace hf",
        "lean_module": "Mathlib.Topology.Bases",
    },
    {
        "id": "image-lindelof",
        "relation": "surjects",
        "map_quals": _mq(),
        "premise_prop": "lindelof",
        "conclusion_prop": "lindelof",
        "lean_term": "LindelofSpace.of_continuous_surjective hf hsurj",
        "lean_module": "Mathlib.Topology.Compactness.Lindelof",
    },
    {
        "id": "image-sigma-compact",
        "relation": "surjects",
        "map_quals": _mq(),
        "premise_prop": "sigma-compact",
        "conclusion_prop": "sigma-compact",
        "lean_term": "⟨fun n => f '' compactCovering _ n, fun n => (isCompact_compactCovering _ n).image hf, by rw [← Set.image_iUnion, iUnion_compactCovering, Set.image_univ, hsurj.range_eq]⟩",
        "lean_module": "Mathlib.Topology.Compactness.SigmaCompact",
    },
    {
        "id": "image-ccc",
        "relation": "surjects",
        "map_quals": _mq(),
        "premise_prop": "countable-chain-condition",
        "conclusion_prop": "countable-chain-condition",
        "lean_term": "TopologyByExample.ccc_of_continuous_surjective hf hsurj hp",
        "lean_module": "TopologyByExample.Theorems.CountableChainCondition",
    },
    {
        "id": "image-strongly-connected",
        "relation": "surjects",
        "map_quals": _mq(),
        "premise_prop": "strongly-connected",
        "conclusion_prop": "strongly-connected",
        "lean_term": "TopologyByExample.stronglyConnectedSpace_of_surjective hsurj hf",
        "lean_module": "TopologyByExample.Theorems.ConnectednessExtremes",
    },
    {
        "id": "image-countable",
        "relation": "surjects",
        "map_quals": _mq(),
        "premise_prop": "countable",
        "conclusion_prop": "countable",
        "lean_term": "hsurj.countable",
        "lean_module": "Mathlib.Basic.Countable.Defs",
    },
    {
        "id": "image-finite",
        "relation": "surjects",
        "map_quals": _mq(),
        "premise_prop": "finite",
        "conclusion_prop": "finite",
        "lean_term": "Finite.of_surjective f hsurj",
        "lean_module": "Mathlib.Basic.Finite.Defs",
    },
    {
        "id": "image-cardinality-less-than-c",
        "relation": "surjects",
        "map_quals": _mq(),
        "premise_prop": "cardinality-less-than-c",
        "conclusion_prop": "cardinality-less-than-c",
        "lean_term": "TopologyByExample.MapConsequences.smallOfSurjective hsurj hp",
        "lean_module": "TopologyByExample.Theorems.MapConsequences",
    },
    {
        "id": "image-cardinality-at-most-c",
        "relation": "surjects",
        "map_quals": _mq(),
        "premise_prop": "cardinality-at-most-c",
        "conclusion_prop": "cardinality-at-most-c",
        "lean_term": "TopologyByExample.MapConsequences.boundedOfSurjective hsurj hp",
        "lean_module": "TopologyByExample.Theorems.MapConsequences",
    },
)

def _subspace_examples():
    ns = "TopologyByExample.Subspaces."

    def inclusion(key, source, target, module, proof, note, **quals):
        return {
            "id": key, "relation": "embeds", "source": source, "target": target,
            "lean_module": "TopologyByExample.Theorems.Subspaces." + module,
            "embed_quals": {**_eq(), **quals}, "lean_proof": proof, "note": note,
        }

    yield inclusion(
        "arens-fort-in-arens", "arens-fort-space", "arens-space", "Arens",
        f"⟨{ns}arens, {ns}arens_embedding, {ns}arens_dense, {ns}arens_not_open⟩",
        "Keep the grid and apex of Arens space and omit all column limits.",
        dense=True, not_open=True)
    yield inclusion(
        "rudin-in-dow-van-mill", "rudin-dowker-space",
        "dow-van-mill-extremally-disconnected-dowker", "Dowker", ns + "rudin_in_dowVanMill",
        "Rudin's space is the nonprincipal part of the Dow–van Mill space.",
        closed=True, nowhere_dense=True)
    yield inclusion(
        "isolated-ordinals-and-endpoint", "fortissimo-aleph-one", "omega-one-plus-one", "Ordinal",
        f"by obtain ⟨f, hf, hd, ho, hc⟩ := {ns}fortissimo_aleph_one_omega_one_plus_one; "
        "exact ⟨f, hf, hd, hc, ho⟩",
        "Keep the isolated countable ordinals and the endpoint.",
        dense=True, not_open=True, not_closed=True)
    yield inclusion(
        "isolated-ordinals-continuum", "discrete-reals", "closed-ordinal-continuum", "Ordinal",
        f"by obtain ⟨f, hf, hd, hp⟩ := {ns}discrete_reals_closed_ordinal; "
        "exact ⟨f, hf, hd, fun hs ↦ hp hs.range_eq⟩",
        "The isolated points form a proper open dense set of cardinality continuum.",
        open=True, dense=True, proper=True)
    for source, target, lemma, proof, note in (
        ("single-ultrafilter", "stone-cech-naturals", "single_ultrafilter",
         "⟨_, h.1, h.2.1, h.2.2⟩", "Keep the principal points and one free ultrafilter."),
        ("free-ultrafilter-in-cantor-space", "cantor-set", "free_ultrafilter_cantor",
         "⟨_, h.1, h.2.1, h.2.2.2⟩", "Use characteristic functions of sets in the ultrafilter."),
    ):
        yield inclusion(
            source + "-dense", source, target, "Ultrafilters",
            f"by have h := {ns}{lemma} (p := Filter.hyperfilter ℕ) Filter.hyperfilter_le_cofinite; "
            f"exact {proof}", note, dense=True, not_open=True)
    yield inclusion(
        "discrete-continuum-in-beta-nat", "discrete-reals", "stone-cech-naturals", "Ultrafilters",
        ns + "discrete_continuum_in_beta_nat",
        "Almost disjoint branches give a discrete set of free ultrafilters.", nowhere_dense=True)
    yield inclusion(
        "discrete-continuum-in-beta-continuum", "discrete-reals", "stone-cech-uncountable",
        "Ultrafilters", f"by have h := {ns}principal (WithTopology.equiv ℝ ⊥); "
        "exact ⟨_, h.1, h.2.1, fun hs ↦ h.2.2 hs.range_eq⟩",
        "The principal ultrafilters form a dense open copy of the underlying discrete space.",
        open=True, dense=True, proper=True)
    yield inclusion(
        "remainder-in-beta-nat", "stone-cech-remainder", "stone-cech-naturals", "Remainder",
        f"⟨Subtype.val, {ns}Remainder.inclusion⟩",
        "The complement of the open dense set of principal points is closed and nowhere dense.",
        closed=True, nowhere_dense=True)
    yield inclusion(
        "sorgenfrey-in-double-arrow", "sorgenfrey-line", "double-arrow", "DoubleArrow",
        f"by obtain ⟨f, hf, -, hd, ho⟩ := {ns}sorgenfreyDoubleArrow; exact ⟨f, hf, hd, ho⟩",
        "Take the upper copy over the open interval in the double arrow.",
        dense=True, not_open=True)
    yield inclusion(
        "rectangles-in-plane", "nested-rectangles", "plane", "Rectangles",
        f"⟨Subtype.val, {ns}rectangles_plane.1, by rw [Subtype.range_val]; "
        f"exact {ns}rectangles_plane.2⟩",
        "The nested rectangles form a closed nowhere dense subset of the plane.",
        closed=True, nowhere_dense=True)
    for target, suffix in (("torus", "torus"), ("closed-square", "square")):
        yield inclusion(
            "rectangles-in-" + target, "nested-rectangles", target, "Rectangles",
            f"by obtain ⟨f, hf, hl, hn⟩ := {ns}rectangles_{suffix}; exact ⟨f, hf, hn, hl⟩",
            "Use a planar chart to embed the nested rectangles.",
            locally_closed=True, nowhere_dense=True)


# Notable concrete verified embeddings and surjections between named canonical spaces.
CONCRETE_RELATIONS: tuple[dict[str, Any], ...] = (
    *_subspace_examples(),
    {
        "id": "earring-in-plane",
        "relation": "embeds",
        "source": "hawaiian-earring",
        "target": "plane",
        "embed_quals": _eq(closed=True),
        "lean_proof": (
            "⟨Subtype.val, TopologyByExample.Earring.isCompact_earring.isClosed."
            "isClosedEmbedding_subtypeVal⟩"
        ),
        "lean_module": "TopologyByExample.Spaces.SparseTwin018",
        "note": "The shrinking circles form a compact subset of the plane.",
    },
    {
        "id": "rationals-dense-in-reals",
        "relation": "embeds",
        "source": "rationals",
        "target": "real-line",
        "embed_quals": {**_eq(dense=True), "not_open": True},
        "lean_proof": (
            "⟨(Rat.cast : ℚ → ℝ), Rat.isDenseEmbedding_coe_real.isEmbedding, "
            "Rat.isDenseEmbedding_coe_real.dense, fun h ↦ (Set.range_nonempty _).ne_empty "
            "(h.interior_eq.symm.trans (interior_eq_empty_iff_dense_compl.mpr dense_irrational))⟩"
        ),
        "lean_module": "Mathlib.Topology.Instances.RatLemmas",
        "note": "The rationals are dense in the real line and have empty interior.",
    },
    {
        "id": "unit-interval-closed-in-reals",
        "relation": "embeds",
        "source": "unit-interval",
        "target": "real-line",
        "embed_quals": {**_eq(closed=True), "not_open": True},
        "lean_proof": (
            "⟨Subtype.val, isClosed_Icc.isClosedEmbedding_subtypeVal, by rw [Subtype.range_val]; "
            "intro h; have hi := h.interior_eq; rw [interior_Icc] at hi; "
            "exact lt_irrefl (0 : ℝ) (hi.ge (Set.left_mem_Icc.mpr zero_le_one)).1⟩"
        ),
        "lean_module": "Mathlib.Topology.Instances.Real.Lemmas",
        "note": "The closed unit interval contains its endpoints, which lie outside its interior in ℝ.",
    },
    {
        "id": "naturals-dense-in-beta-nat",
        "relation": "embeds",
        "source": "discrete-naturals",
        "target": "stone-cech-naturals",
        "embed_quals": {**_eq(open_=True, dense=True), "proper": True},
        "lean_proof": (
            "⟨(pure : ℕ → Ultrafilter ℕ), ⟨isDenseEmbedding_pure.isEmbedding, "
            "TopologyByExample.StoneCechRemainder.isOpen_range_pure⟩, denseRange_pure, "
            "fun hs ↦ (show Nonempty TopologyByExample.StoneCechRemainder from inferInstance).elim "
            "fun u ↦ u.property (hs u.val)⟩"
        ),
        "lean_module": "TopologyByExample.Spaces.StoneCechRemainder",
        "note": "The principal ultrafilters form a proper open dense copy of ℕ in βℕ.",
    },
    {
        "id": "particular-point-open-point",
        "relation": "embeds",
        "source": "one-point-space",
        "target": "particular-point-countable",
        "embed_quals": {**_eq(open_=True, dense=True), "proper": True},
        "lean_proof": "TopologyByExample.ClosedExtension.newPointEmbedding (0 : ℕ)",
        "lean_module": "TopologyByExample.Operators.ClosedExtensionSingletons",
        "note": "Every nonempty open set contains the particular point, which is open and dense.",
    },
    {
        "id": "particular-point-closed-point",
        "relation": "embeds",
        "source": "one-point-space",
        "target": "particular-point-countable",
        "embed_quals": {**_eq(closed=True), "nowhere_dense": True, "proper": True},
        "lean_proof": "TopologyByExample.ClosedExtension.oldPointEmbedding (0 : ℕ)",
        "lean_module": "TopologyByExample.Operators.ClosedExtensionSingletons",
        "note": "An ordinary point is closed and nowhere dense in the particular point topology.",
    },
    {
        "id": "sierpinski-open-point",
        "relation": "embeds",
        "source": "one-point-space",
        "target": "sierpinski-space",
        "embed_quals": {**_eq(open_=True, dense=True), "proper": True},
        "lean_proof": "TopologyByExample.SubspaceMaps.sierpinski_open",
        "lean_module": "TopologyByExample.Theorems.SubspaceMaps",
        "note": "The open point of Sierpiński space is dense.",
    },
    {
        "id": "sierpinski-closed-point",
        "relation": "embeds",
        "source": "one-point-space",
        "target": "sierpinski-space",
        "embed_quals": {**_eq(closed=True), "nowhere_dense": True, "proper": True},
        "lean_proof": "TopologyByExample.SubspaceMaps.sierpinski_closed",
        "lean_module": "TopologyByExample.Theorems.SubspaceMaps",
        "note": "The closed point of Sierpiński space is nowhere dense.",
    },
)
