"""Reviewed signed inputs for the profile bounds on spaces in Type.

The problem numbers refer to data/open-problems/solutions/TBE-OP-*.yaml for
authorship and proof declarations. A number alone is never a rule. The same
signed predicates used below to construct SAT clauses and named facts define
the exact targets submitted to the compiled catalogue checker. In particular,
a new award or signature-index match cannot change the bounds by itself.

Only the checker imports solution modules. Main-library Lean remains independent
of the open problems. See notes/scoring/reuse for the original audit.
"""

from __future__ import annotations

from collections.abc import Iterator

from .content import CONTENT_DIR, Content, Literal, parse_literal, space_requirements


# Modules under OpenProblems.Resolved, with the problem number, carrier and
# signed property. The carrier's complete transitive requirements must be empty.
_NAMED = {
    "BernsteinNiemytzkiCorkscrewCompactOpen": (
        (5944, "bernstein-niemytzki-corkscrew", "~compact-open-homeo-group"),
        (5968, "deleted-bernstein-niemytzki-corkscrew", "~compact-open-homeo-group"),
    ),
    "CompactOpenQuestions": (
        (5945, "bridge-tree-balogh", "~compact-open-homeo-group"),
        (5946, "bridge-tree-bing-h", "~compact-open-homeo-group"),
        (5947, "bridge-tree-corkscrew", "~compact-open-homeo-group"),
        (5948, "bridge-tree-corkscrew-balogh", "~compact-open-homeo-group"),
        (5949, "bridge-tree-deleted-corkscrew", "~compact-open-homeo-group"),
        (5950, "bridge-tree-deleted-corkscrew-balogh", "~compact-open-homeo-group"),
        (5951, "bridge-tree-deleted-plank", "~compact-open-homeo-group"),
        (5952, "bridge-tree-deleted-plank-balogh", "~compact-open-homeo-group"),
        (5953, "bridge-tree-omega-one-plus-one", "~compact-open-homeo-group"),
        (5954, "bridge-tree-ordinal", "~compact-open-homeo-group"),
        (5955, "bridge-tree-plank", "~compact-open-homeo-group"),
        (5956, "bridge-tree-plank-balogh", "~compact-open-homeo-group"),
        (5957, "bridge-tree-plank-ordinal", "~compact-open-homeo-group"),
        (5958, "bridge-tree-point", "~compact-open-homeo-group"),
        (5987, "knaster-balogh-bouquet", "~compact-open-homeo-group"),
        (5988, "knaster-bing-h-bouquet", "~compact-open-homeo-group"),
        (5989, "knaster-deleted-corkscrew-bouquet", "~compact-open-homeo-group"),
        (5990, "knaster-deleted-plank-bouquet", "~compact-open-homeo-group"),
        (5992, "knaster-omega-one-bouquet", "~compact-open-homeo-group"),
        (5993, "knaster-omega-one-plus-one-bouquet", "~compact-open-homeo-group"),
        (5994, "knaster-omega-one-tychonoff-bouquet", "~compact-open-homeo-group"),
        (5995, "knaster-rudin-bouquet", "~compact-open-homeo-group"),
        (5996, "knaster-tychonoff-corkscrew-bouquet", "~compact-open-homeo-group"),
        (5997, "knaster-tychonoff-plank-bouquet", "~compact-open-homeo-group"),
        (6000, "nested-angles", "~compact-open-homeo-group"),
        (6001, "niemytzki-plane", "~compact-open-homeo-group"),
        (6004, "radial-interval", "compact-open-homeo-group"),
        (6005, "rational-tangent-disc", "~compact-open-homeo-group"),
        (6010, "topologists-sine-curve", "~compact-open-homeo-group"),
        (6014, "uniform-corkscrew-cone", "~compact-open-homeo-group"),
        (6016, "wheel-without-hub", "~compact-open-homeo-group"),
    ),
    "CompactOpenQuestionsPart02": (
        (5985, "infinite-broom", "~compact-open-homeo-group"),
        (6015, "wheel-detached-spokes", "~compact-open-homeo-group"),
    ),
    "CorkscrewBernsteinCompactOpen": (
        (5969, "deleted-corkscrew-bernstein-space", "~compact-open-homeo-group"),
        (6011, "tychonoff-corkscrew-bernstein-space", "~compact-open-homeo-group"),
    ),
    "CorkscrewTreeCompactOpen": (
        (5966, "corkscrew-dispersion-tree", "~compact-open-homeo-group"),
        (5967, "corkscrew-dispersion-tree-rudin", "~compact-open-homeo-group"),
        (6012, "ultrafilter-corkscrew-tree-rudin", "~compact-open-homeo-group"),
        (6013, "ultrafilter-corkscrew-tree-unit", "~compact-open-homeo-group"),
    ),
    "FrontierMinedNamedABC": (
        (5529, "arens-square", "~bihomogeneous"),
        (5562, "comb-space", "~finitely-many-orbits"),
        (5567, "compact-t1-non-compact-open-homeo-space", "finitely-many-orbits"),
        (5568, "compact-t1-non-compact-open-homeo-space", "homeomorphism-fixed-point-property"),
        (5584, "countable-power-cofinite-naturals", "compact-open-homeo-group"),
    ),
    "FrontierMinedNamedDEF": (
        (5598, "either-or", "compact-open-homeo-group"),
    ),
    "FrontierMinedNamedGHI": (
        (5616, "half-disc", "~strongly-2-homogeneous"),
        (5632, "hilbert-cube", "strongly-locally-homogeneous"),
        (5634, "infinite-cage", "~rigid"),
        (5637, "irrational-coordinate-plane", "bihomogeneous"),
        (5640, "irrational-coordinate-plane", "homogeneous"),
    ),
    "FrontierMinedNamedJKLM": (
        (5644, "k-topology", "~abelian-homeomorphism-group"),
        (5645, "k-topology", "~compact-open-homeo-group"),
        (5646, "k-topology", "~countable-homeomorphism-group"),
        (5659, "michael-line-times-irrationals", "finitely-many-orbits"),
        (5662, "misra-e0", "~countable-homeomorphism-group"),
        (5667, "modified-fort", "compact-open-homeo-group"),
        (5668, "modified-fort", "finitely-many-orbits"),
        (5669, "modified-fort", "~homeomorphism-fixed-point-property"),
    ),
    "FrontierMinedNamedNOPQ": (
        (5673, "nested-angles", "~rigid"),
        (5677, "nested-rectangles", "~rigid"),
        (5678, "omega-one", "~compact-open-homeo-group"),
        (5679, "omega-one", "homeomorphism-fixed-point-property"),
        (5682, "omega-one-closed-extension", "~compact-open-homeo-group"),
        (5690, "oscillatory-punctiform-graph", "countable-dimensional"),
        (5691, "oscillatory-punctiform-graph", "finite-dimensional"),
        (5692, "oscillatory-punctiform-graph", "~homogeneous"),
        (5694, "oscillatory-punctiform-graph", "punctiform"),
        (5698, "pseudo-arc", "~strongly-2-homogeneous"),
        (5700, "pseudo-arc", "~torsion-homeomorphism-group"),
    ),
    "FrontierMinedNamedRS": (
        (5702, "rational-affine-plane-co-line-space", "~torsion-homeomorphism-group"),
        (5703, "rational-intervals-upper-set-space", "~homeomorphism-fixed-point-property"),
        (5710, "real-direct-sum", "~torsion-homeomorphism-group"),
        (5724, "right-order-reals-times-discrete-reals", "~compact-open-homeo-group"),
        (5725, "rigid-compact-comb-attachment", "countable-dimensional"),
        (5728, "rigid-compact-comb-attachment", "weakly-infinite-dimensional"),
        (5734, "rigid-nowhere-locally-compact-polish", "weakly-infinite-dimensional"),
        (5736, "rp3-stick", "~torsion-homeomorphism-group"),
        (5737, "rsw-space", "~open-orbits"),
        (5758, "split-interval-pseudo-arc", "hereditarily-separable"),
        (5760, "stationary-graph-double-quotient", "~countably-compact"),
    ),
    "FrontierMinedNamedTUVWXYZ": (
        (5766, "telophase", "finitely-many-orbits"),
        (5767, "telophase", "homeomorphism-fixed-point-property"),
        (5779, "two-closed-intervals", "~homeomorphism-fixed-point-property"),
    ),
    "HighDimDispersionCompactOpen": (
        (5984, "high-dim-dispersion-polish-space", "~compact-open-homeo-group"),
    ),
    "LexicographicDowkerConeCompactOpen": (
        (5999, "lexicographic-dowker-cone", "~compact-open-homeo-group"),
    ),
    "MultiCatLayer009": (
        (5563, "compact-clopen-transversal", "~bihomogeneous"),
        (5564, "compact-clopen-transversal", "~homogeneous"),
    ),
    "MultiCatLayer015": (
        (5633, "infinite-cage", "~compact-open-homeo-group"),
    ),
}

# Each entry preserves the order and signs in the refuted existential statement.
_FORBIDDEN = {
    "BiconnectedLindelof": (
        (9835, "biconnected hereditarily-lindelof ~cardinality-at-most-2-to-c"),
    ),
    "CWFixedBaire": (
        (9076, "cw-complex fixed-point-property ~baire"),
    ),
    "CompletelyNormalCoreCompact": (
        (10958, "completely-normal core-compact ~locally-compact"),
    ),
    "CompletelyNormalNoetherian": (
        (11107, "completely-normal noetherian ~locally-path-connected"),
    ),
    "CoreCompactGame": (
        (11282, "core-compact ~strongly-choquet unique-sequential-limits"),
    ),
    "CoreCompactRefutations": (
        (9850, "core-compact unique-sequential-limits ~locally-compact"),
        (10668, "core-compact p-space ~locally-compact"),
    ),
    "DenseCountable": (
        (11373, "countable-dense-homogeneous countable-pi-weight ~t2"),
    ),
    "EDGroupTests": (
        (8967, "admits-topological-group-structure contains-beta-nat extremally-disconnected"),
    ),
    "FrontierMinedCurated100Shard04": (
        (8576, "perfectly-normal sigma-compact ~weight-at-most-c"),
    ),
    "FrontierMinedCurated100Shard06": (
        (9859, "has-countable-dispersion-set unique-sequential-limits ~well-filtered"),
        (9897, "admits-topological-group-structure linearly-orderable ~hereditarily-paracompact"),
    ),
    "FrontierMinedCurated100Shard07": (
        (10314, "cw-complex has-countable-dispersion-set ~frechet-urysohn"),
    ),
    "FrontierMinedCurated100Shard08": (
        (10839, "corson-compact locally-connected ~locally-path-connected"),
    ),
    "FrontierMinedCurated100Shard08Part02": (
        (11021, "cw-complex has-countable-dispersion-set ~baire"),
        (11083, "extremally-disconnected sequentially-compact ~countable-chain-condition"),
    ),
    "MultiCatLayer008": (
        (9766, "linearly-orderable ~countable-dense-homogeneous ~has-countable-dispersion-set"),
        (9922, "linearly-orderable separable ~has-countable-dispersion-set"),
    ),
    "MultiCatLayer009": (
        (10755, "fully-t4 ~has-nontrivial-convergent-sequence ~well-filtered"),
    ),
    "MultiCatLayer039": (
        (6987, "countably-compact perfectly-normal ~countable-chain-condition"),
    ),
    "MultiCatLayer048": (
        (9697, "linearly-orderable perfectly-normal ~paracompact"),
        (10444, "linearly-orderable perfectly-normal ~metacompact"),
    ),
    "MultiCatLayer051": (
        (7092, "countable-dense-homogeneous second-countable ~fully-normal"),
        (7265, "countable-dense-homogeneous second-countable ~t2"),
        (7366, "countable-dense-homogeneous second-countable ~sober"),
        (7528, "countable-dense-homogeneous second-countable ~urysohn"),
        (7536, "countable-dense-homogeneous second-countable ~functionally-hausdorff"),
        (7558, "countable-dense-homogeneous second-countable ~submetrizable"),
        (7656, "countable-dense-homogeneous second-countable ~countably-paracompact"),
        (7787, "countable-dense-homogeneous second-countable ~countably-metacompact"),
        (7845, "countable-dense-homogeneous second-countable ~fully-t4"),
        (7846, "countable-dense-homogeneous second-countable ~hereditarily-paracompact"),
        (7895, "countable-dense-homogeneous second-countable ~coherent"),
        (8292, "countable-dense-homogeneous second-countable ~normal"),
        (8334, "countable-dense-homogeneous second-countable ~completely-normal"),
        (8513, "countable-dense-homogeneous second-countable ~semiregular"),
    ),
    "MultiCatLayer053": (
        (8707, "admits-topological-group-structure contractible ~locally-connected"),
        (9049, "admits-topological-group-structure contractible ~locally-path-connected"),
    ),
    "MultiCatLayer055": (
        (9425, "locally-relatively-compact sigma-locally-finite-base ~paracompact"),
        (9480, "locally-relatively-compact sigma-locally-finite-base ~countably-paracompact"),
        (10408, "locally-relatively-compact sigma-locally-finite-base ~metacompact"),
        (10550, "anticompact locally-relatively-compact ~hereditarily-paracompact"),
        (11071, "anticompact locally-relatively-compact ~sigma-locally-finite-base"),
    ),
    "MultiCatLayer056": (
        (7580, "corson-compact homogeneous ~first-countable"),
        (7830, "corson-compact homogeneous ~weight-at-most-c"),
        (7956, "corson-compact homogeneous ~cardinality-at-most-2-to-c"),
        (8313, "pseudocompact submetrizable ~cardinality-at-most-2-to-c"),
    ),
    "MultiCatLayer057": (
        (9421, "kc-square locally-path-connected ~locally-arc-connected"),
        (9475, "kc-space locally-path-connected ~locally-arc-connected"),
    ),
    "MultiCatLayer058": (
        (9786, "cardinality-c linearly-orderable ~weight-at-most-c"),
    ),
    "NonModuleProfiles": (
        (8666, "biconnected limit-point-compact ~countably-compact"),
        (8947, "biconnected limit-point-compact ~countably-metacompact"),
        (9184, "biconnected limit-point-compact ~countably-paracompact"),
    ),
    "ProfilesMulti": (
        (8501, "admits-topological-group-structure contains-beta-nat sequentially-compact"),
        (10569, "contains-beta-nat kc-square sequentially-compact"),
        (10571, "contains-beta-nat regular sequentially-compact"),
        (10664, "completely-regular contains-beta-nat sequentially-compact"),
        (10666, "contains-beta-nat kc-space sequentially-compact"),
        (10743, "contains-beta-nat sequentially-compact zero-dimensional"),
    ),
    "ProfilesMultiPart03": (
        (9511, "alexandrov fixed-point-property ~second-category"),
        (9547, "alexandrov fixed-point-property ~baire"),
        (9687, "extremally-disconnected sequential ~locally-connected"),
    ),
    "RothbergerPunctiform": (
        (11484, "locally-hausdorff ~punctiform strategically-rothberger"),
    ),
    "ScottParacompact": (
        (11292, "~locally-relatively-compact paracompact scott"),
        (11380, "locally-relatively-compact ~paracompact scott"),
    ),
    "SmallRefutations": (
        (11328, "~countable-chain-condition extremally-disconnected finitely-generated-homology"),
        (11384, "locally-compact sigma-locally-finite-k-network ~weakly-first-countable"),
        (11421, "~basically-disconnected finitely-generated-homology locally-countable"),
        (11438, "compact-open-basis sigma-locally-finite-k-network ~w-space"),
    ),
    "TheoryEngineBatch": (
        (8586, "admits-topological-group-structure linearly-orderable ~paracompact"),
        (8969, "admits-topological-group-structure linearly-orderable ~metacompact"),
        (9122, "has-countable-dispersion-set sequentially-discrete ~well-filtered"),
    ),
}

# Module, declaration (relative to TopologyByExample), premises in binder
# order, conclusion. Specialise even universe-polymorphic results to Type.
_RULES = (
    (
        "OpenProblems.Resolved.SoberHomogeneous",
        "OpenProblems.Resolved.SoberHomogeneous.t2Space",
        "sober strongly-locally-homogeneous", "t2",
    ),
    (
        "Theorems.CdhMetrizable",
        "OpenProblems.Solutions.CdhSeparation.metrizable_of_secondCountable_cdh",
        "second-countable countable-dense-homogeneous", "metrizable",
    ),
    (
        "OpenProblems.Resolved.ProfilesMulti",
        "OpenProblems.Solutions.AgyProfilesBetaSeqCompact.not_containsBetaNat_of_kcSpace_seqCompactSpace",
        "kc-space sequentially-compact", "~contains-beta-nat",
    ),
    (
        "OpenProblems.Resolved.ProfilesMulti",
        "OpenProblems.Solutions.AgyProfilesBetaSeqCompact.not_containsBetaNat_of_r1Space_seqCompactSpace",
        "r1 sequentially-compact", "~contains-beta-nat",
    ),
    (
        "Theorems.DispersionSetWellFiltered",
        "DispersionSetWellFiltered.wellFilteredSpace",
        "unique-sequential-limits has-countable-dispersion-set", "well-filtered",
    ),
    (
        "Theorems.SigmaCompactPerfectlyNormalWeight",
        "weightAtMostContinuum_of_sigmaCompactSpace_of_perfectlyNormalSpace",
        "perfectly-normal sigma-compact", "weight-at-most-c",
    ),
    (
        "Theorems.UniqueSequentialPaths",
        "LocallyArcConnectedSpace.of_kcSpace",
        "kc-space locally-injectively-path-connected", "locally-arc-connected",
    ),
    (
        "Slices.FiniteT0.BundlePart03",
        "FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace",
        "finite t0 rationally-acyclic", "fixed-point-property",
    ),
    (
        "Slices.FiniteT0.BundlePart01",
        "FiniteT0.contractibleSpace_of_admitsHSpaceStructure",
        "finite t0 connected h-space", "contractible",
    ),
    (
        "Slices.FiniteT0.BundlePart04",
        "FinitePoset.discreteTopology_of_not_homeomorphismFixedPointProperty",
        "finite t0 completely-normal semiregular abelian-homeomorphism-group "
        "~homeomorphism-fixed-point-property", "discrete",
    ),
)


def modules() -> list[str]:
    """Additional imports for the fixed checker, without importing all solutions."""
    names = {"OpenProblems.Resolved." + name for name in _NAMED.keys() | _FORBIDDEN.keys()}
    names.update(mod for mod, *_ in _RULES)
    return sorted("TopologyByExample." + name for name in names)


def _canonical(c: Content) -> bool:
    cached = c.__dict__.get("_reuse_canonical")
    if cached is None:
        cached = c.root.resolve() == CONTENT_DIR.resolve()
        c.__dict__["_reuse_canonical"] = cached
    return cached


def _literal(c: Content, term: str) -> Literal:
    pid, value = parse_literal(term)
    if pid not in c.properties or not c.properties[pid].lean:
        raise ValueError(f"missing formal property for bounds: {pid}")
    return pid, value


def _cells(c):
    for group in _NAMED.values():
        for number, sid, term in group:
            if sid not in c.spaces or not c.spaces[sid].lean:
                raise ValueError(f"missing formal space for bounds: {sid}")
            if space_requirements(c, sid):
                raise ValueError(f"conditional space in unconditional bounds: {sid}")
            yield f"TBE-OP-{number}", sid, *_literal(c, term)


def _named_by_space(c: Content) -> dict[str, tuple[tuple[str, str, bool], ...]]:
    cached = c.__dict__.get("_reuse_named_by_space")
    if cached is not None:
        return cached
    grouped: dict[str, list[tuple[str, str, bool]]] = {}
    for key, sid, pid, truth in _cells(c):
        grouped.setdefault(sid, []).append((key, pid, truth))
    out = {sid: tuple(items) for sid, items in grouped.items()}
    c.__dict__["_reuse_named_by_space"] = out
    return out


def _exclusions(c):
    for group in _FORBIDDEN.values():
        for number, row in group:
            yield f"TBE-OP-{number}", tuple(_literal(c, term) for term in row.split())


def _rules(c):
    for _, name, inputs, output in _RULES:
        premises = tuple(_literal(c, term) for term in inputs.split())
        yield "TopologyByExample." + name, premises, _literal(c, output)


def named_facts(c: Content) -> Iterator[tuple[str, str, bool]]:
    """Yield unconditional (space, property, truth) triples for canonical data."""
    if _canonical(c):
        for _, sid, pid, truth in _cells(c):
            yield sid, pid, truth


def named_support(c: Content, space: str, missing: set[str]) -> Iterator[tuple[str, str, bool]]:
    """Match an exact carrier and requested properties to their original signed answers."""
    if missing and _canonical(c):
        for key, pid, truth in _named_by_space(c).get(space, ()):
            if pid in missing:
                yield key, pid, truth


def clauses(c: Content) -> Iterator[tuple[Literal, ...]]:
    """Yield disjunctions of signed property literals for the Type bounds."""
    if _canonical(c):
        for _, row in _exclusions(c):
            yield tuple((pid, not value) for pid, value in row)
        for _, premises, goal in _rules(c):
            yield tuple((pid, not value) for pid, value in premises) + (goal,)


def _solution(problem: str, truth: bool) -> str:
    from .open_problems import DEFAULT_SOLUTIONS_PATH, parse_solution_file
    from .yaml_load import safe_load_yaml

    path = DEFAULT_SOLUTIONS_PATH / (problem + ".yaml")
    awards = parse_solution_file(safe_load_yaml(path.read_text(encoding="utf-8")),
                                 source=str(path), expected_pid=problem)
    side = "proved" if truth else "disproved"
    proofs = [a.lean_declaration for a in awards if a.resolution == a.side == side]
    if len(proofs) != 1:
        raise ValueError(f"{problem}: expected one {side} declaration for the profile bounds")
    return proofs[0]


def claims(c: Content):
    """Check the signed inputs against the compiled original declarations."""
    from .catalogue import chain, claim, prop, spaces

    if not _canonical(c):
        return

    def at(lit, carrier="X"):
        pid, value = lit
        return prop(c.properties[pid].lean, carrier, value)

    for key, sid, pid, truth in _cells(c):
        target = at((pid, truth), c.spaces[sid].lean["type"])
        yield claim("bounds/" + key, [], target, _solution(key, truth))
    for key, row in _exclusions(c):
        target = ["not", ["existsSpace", chain("and", map(at, row))]]
        yield claim("bounds/" + key, [], target, _solution(key, False))
    for name, premises, goal in _rules(c):
        # Pass every argument explicitly, including class instances. This checks
        # the chosen hypotheses without relying on unrelated instance search.
        binders = spaces(level="Type")
        binders.extend(["hyp", f"h{i}", at(lit)] for i, lit in enumerate(premises))
        yield claim("bounds/" + name, binders, at(goal), "@" + name,
                    [binder[1] for binder in binders])
