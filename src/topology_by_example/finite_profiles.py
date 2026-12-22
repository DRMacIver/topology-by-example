"""The finite T₀ classification as guarded clauses over the catalogue alphabet.

The disjunctions are those of FinitePoset.FullUpperBound.fullClauses. Each is
checked independently against the compiled finite-space exclusion rules, as
are the meanings of the 32 coordinates. No size-one variable is counted.
"""

from collections.abc import Mapping

# Indices in the finite-space theorem, in order. Only size-one is local.
COORDINATES = (
    "discrete", "indiscrete", "empty-space-property", "size-one",
    "almost-discrete", "uniquely-homogeneous", "rigid", "abelian-homeomorphism-group",
    "normal", "completely-normal", "semiregular", "extremally-disconnected",
    "dim-at-most-one", "connected", "hereditarily-connected", "hyperconnected",
    "ultraconnected", "biconnected", "has-dispersion-point", "fixed-point-property",
    "homeomorphism-fixed-point-property", "h-space", "simply-connected", "aspherical",
    "abelian-fundamental-group", "finite-fundamental-group", "torsion-free-fundamental-group",
    "acyclic", "rationally-acyclic", "torsion-free-homology", "trivial-first-homology",
    "euler-characteristic-zero",
)

# The signed assertions in each line form one disjunction. The ambient
# hypotheses are mandatory for every use, even when a rule holds more generally.
_COVER = """\
~discrete ~almost-discrete
~discrete completely-normal
~discrete semiregular
~discrete extremally-disconnected
discrete ~uniquely-homogeneous
~indiscrete uniquely-homogeneous
~indiscrete biconnected
indiscrete ~empty-space-property
indiscrete ~size-one
~empty-space-property ~has-dispersion-point
~empty-space-property euler-characteristic-zero
~size-one has-dispersion-point
~almost-discrete completely-normal
~almost-discrete homeomorphism-fixed-point-property
~uniquely-homogeneous abelian-homeomorphism-group
~rigid abelian-homeomorphism-group
rigid ~hereditarily-connected
~normal dim-at-most-one
~normal aspherical
~normal finite-fundamental-group
normal ~completely-normal
normal ~ultraconnected
completely-normal ~hereditarily-connected
~extremally-disconnected aspherical
~extremally-disconnected finite-fundamental-group
extremally-disconnected ~hyperconnected
~dim-at-most-one torsion-free-fundamental-group
connected ~hyperconnected
connected ~ultraconnected
connected ~biconnected
connected ~fixed-point-property
connected ~simply-connected
~hereditarily-connected hyperconnected
biconnected ~has-dispersion-point
~fixed-point-property homeomorphism-fixed-point-property
fixed-point-property ~rationally-acyclic
~simply-connected finite-fundamental-group
~simply-connected torsion-free-fundamental-group
~aspherical torsion-free-fundamental-group
~acyclic rationally-acyclic
~acyclic torsion-free-homology
~acyclic trivial-first-homology
~rationally-acyclic ~euler-characteristic-zero
~discrete size-one ~homeomorphism-fixed-point-property
~discrete uniquely-homogeneous ~abelian-homeomorphism-group
discrete ~semiregular ~extremally-disconnected
discrete ~extremally-disconnected h-space
indiscrete ~rigid homeomorphism-fixed-point-property
empty-space-property ~normal h-space
~almost-discrete semiregular extremally-disconnected
~almost-discrete ~ultraconnected has-dispersion-point
almost-discrete extremally-disconnected ~biconnected
~rigid hereditarily-connected ~has-dispersion-point
~abelian-homeomorphism-group dim-at-most-one ~has-dispersion-point
~normal ~connected ultraconnected
~completely-normal hereditarily-connected ~hyperconnected
completely-normal ~biconnected has-dispersion-point
~extremally-disconnected ~connected hyperconnected
~dim-at-most-one ~fixed-point-property simply-connected
~dim-at-most-one ~aspherical torsion-free-homology
~dim-at-most-one finite-fundamental-group ~trivial-first-homology
~connected ~h-space abelian-fundamental-group
~connected ~h-space acyclic
~simply-connected ~aspherical acyclic
~simply-connected aspherical ~acyclic
~aspherical ~abelian-fundamental-group torsion-free-homology
~abelian-fundamental-group finite-fundamental-group ~rationally-acyclic
~abelian-fundamental-group finite-fundamental-group ~trivial-first-homology
~abelian-fundamental-group torsion-free-fundamental-group ~torsion-free-homology
~abelian-fundamental-group torsion-free-fundamental-group ~trivial-first-homology
abelian-fundamental-group ~finite-fundamental-group ~torsion-free-fundamental-group
~finite-fundamental-group ~torsion-free-fundamental-group trivial-first-homology
~finite-fundamental-group ~torsion-free-homology trivial-first-homology
acyclic ~rationally-acyclic ~torsion-free-homology
discrete almost-discrete ~normal ~has-dispersion-point
discrete ~rigid ~completely-normal ~semiregular
empty-space-property ~aspherical ~finite-fundamental-group ~euler-characteristic-zero
abelian-homeomorphism-group normal ~dim-at-most-one ~has-dispersion-point
~h-space ~aspherical ~abelian-fundamental-group ~euler-characteristic-zero
discrete ~abelian-homeomorphism-group ~completely-normal ~semiregular homeomorphism-fixed-point-property
empty-space-property ~connected simply-connected ~abelian-fundamental-group ~trivial-first-homology
~dim-at-most-one ~connected ~aspherical abelian-fundamental-group ~euler-characteristic-zero
~connected ~aspherical ~abelian-fundamental-group finite-fundamental-group euler-characteristic-zero
"""

COVER = tuple(
    tuple((token.removeprefix("~"), not token.startswith("~")) for token in line.split())
    for line in _COVER.splitlines()
)
_REQUIRED = (set(COORDINATES) - {"size-one"}) | {"finite", "t0", "subsingleton"}


def finite_t0_clauses(var: Mapping[str, int]) -> tuple[tuple[int, ...], ...]:
    """Return guarded DIMACS clauses, with no auxiliaries, for a full alphabet."""
    if not _REQUIRED.issubset(var):
        return ()
    guard = (-var["finite"], -var["t0"])
    one = (var["subsingleton"], -var["empty-space-property"])
    clauses = []
    for clause in COVER:
        # D ∨ (s ∧ ¬e) becomes (D ∨ s) ∧ (D ∨ ¬e).
        # D ∨ ¬(s ∧ ¬e) is already a disjunction, D ∨ ¬s ∨ e.
        rest = tuple(var[p] if value else -var[p] for p, value in clause if p != "size-one")
        if ("size-one", True) in clause:
            clauses.extend(guard + rest + (lit,) for lit in one)
        elif ("size-one", False) in clause:
            clauses.append(guard + rest + tuple(-lit for lit in one))
        else:
            clauses.append(guard + rest)
    return tuple(clauses)


def finite_t0_claims(content):
    """Check the coordinate dictionary and coverage of each disjunction in Lean."""
    from topology_by_example.catalogue import claim, spaces

    def apply(fn, *args):
        for arg in args:
            fn = ["apply", fn, arg]
        return fn

    ns = "TopologyByExample.FinitePoset."
    variables = spaces(level="Type")
    for i, p in enumerate(COORDINATES):
        coordinate = apply(ns + "coordinate", str(i))
        predicate = apply(ns + "Property.holds", "X", coordinate)
        if p == "size-one":
            meaning = ["and", content.properties["subsingleton"].lean,
                       ["not", content.properties["empty-space-property"].lean]]
            proof = ns + "coordinate_three_iff"
        else:
            meaning, proof = content.properties[p].lean, "Iff.rfl"
        yield claim(f"finite-t0/{p}", variables, ["iff", predicate, meaning], proof)

    guarded = variables + [
        ["inst", "hf", content.properties["finite"].lean],
        ["inst", "ht", content.properties["t0"].lean],
    ]
    for i, clause in enumerate(COVER):
        items = "List.nil"
        for p, value in reversed(clause):
            pair = apply("Prod.mk", str(COORDINATES.index(p)), "true" if value else "false")
            items = apply("List.cons", pair, items)
        goal = apply(ns + "HoldsClause", "X", items)
        yield claim(f"finite-t0/clause/{i}", guarded, goal,
                    "by apply TopologyByExample.FinitePoset.holdsClause_of_coveredBy; decide +kernel")
