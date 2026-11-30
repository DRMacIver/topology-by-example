# Parcel: three small spaces for the separation study

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the separation study is published (`content/slices/separation.md`); every parcel is integrated, and `Wip/` files named here have moved to their final modules. Where it differs from the repository, the repository is right.

Working note (AI agent, 2026-11-29). Lean files under `lean/TopologyByExample/Wip/` (not imported by
anything; they move to `Spaces/` at integration). All three build with no warnings, pass
`lake exe runLinter TopologyByExample.Wip.<Name>`, contain no `sorry`, and every declaration checked
depends only on `propext`, `Classical.choice`, `Quot.sound`.

Row order (merged, 20 properties): **FC SC sep Lin met T2 cpt σc cc sc WLC | T0 T1 T2½ reg CR nor CN PN**.

The separation basis assumed below is the research note's (§2.2), all Mathlib instances:
T1⇒T0, T2⇒T1, T2½⇒T2, CR⇒reg, CN⇒nor, PN⇒CN, T0∧reg⇒T2½, T1∧nor⇒reg (chain via R₀ and Urysohn's
lemma), PN⇒CR (chain). The other implications named are existing `content/theorems/` records.
Every derived value below was also checked by compiling the derivation (instance search) in a
scratch file.

## 1. The two-point indiscrete space

- **File:** `Wip/IndiscretePair.lean`, module `TopologyByExample.Wip.IndiscretePair`.
- **Type:** Mathlib's `WithTopology Bool ⊤` (`⊤` is the indiscrete topology; Mathlib already has the
  `IndiscreteTopology (WithTopology α ⊤)` instance). No new type defined.
- **Definition:** the set {0, 1} whose only open sets are ∅ and the whole space.
- **Row:** `11110011111 | 00011111`.

| value | how |
|---|---|
| T0 false | **direct**: `TopologyByExample.IndiscretePair.not_t0Space` (from the general `TopologyByExample.IndiscreteTopology.not_t0Space`, any nontrivial indiscrete space) |
| PN true | **direct**: `TopologyByExample.IndiscretePair.perfectlyNormalSpace` (from the general instance `TopologyByExample.IndiscreteTopology.perfectlyNormalSpace`) |
| finite (secondary) | instance (`WithTopology` has `Finite`) |
| T1, T2, T2½ false | T1⇒T0, T2⇒T1, T2½⇒T2 |
| CN, nor true | PN⇒CN⇒nor |
| CR, reg true | PN⇒CR⇒reg |
| met false | metrizable ⇒ T2 (then ¬T2) |
| cpt, SC, countable | finite ⇒ compact / second countable / countable |
| FC | SC ⇒ FC |
| sep, Lin, σc | countable ⇒ … |
| cc, WLC | compact ⇒ … |
| sc | FC ⇒ Fréchet–Urysohn ⇒ sequential; sequential ∧ cc ⇒ sc |

**Results** (all Lean):

- `TopologyByExample.IndiscretePair.isOpen_iff`: the open sets are ∅ and the whole space.
- `TopologyByExample.IndiscretePair.continuous`: every map into it is continuous.
- `TopologyByExample.IndiscretePair.tendsto`: every map tends to every point along any filter (every
  sequence converges to both points).
- `TopologyByExample.IndiscretePair.connectedSpace` (instance): connected; from the general
  instance `TopologyByExample.IndiscreteTopology.preconnectedSpace` (indiscrete ⇒ preconnected).

Side declaration: `WithTopology.instNontrivial` (a nontrivial type with any topology is
nontrivial), needed for `not_t0Space`. It is a general instance on a Mathlib type.

## 2. The cofinite topology on ℕ

- **File:** `Wip/CofiniteNat.lean`, module `TopologyByExample.Wip.CofiniteNat`.
- **Type:** Mathlib's `CofiniteTopology ℕ` (now `WithTopology ℕ TopologicalSpace.cofinite`).
- **Definition:** ℕ, with open sets ∅ and the sets with finite complement.
- **Row:** `11110011111 | 11000000` (as the research note said).

| value | how |
|---|---|
| countable (secondary) | instance; **new general instance** `WithTopology.instCountable` (Mathlib has `Finite`/`Infinite` for `WithTopology` but not `Countable`) |
| T1 true | Mathlib instance (`Topology/Separation/Basic.lean`) |
| T2 false | **direct**: `TopologyByExample.CofiniteNat.not_t2Space` |
| SC true | **direct**: `TopologyByExample.CofiniteNat.secondCountableTopology` (from the instance `TopologyByExample.CofiniteNat.firstCountableTopology` plus countable, via Mathlib's countable ∧ FC ⇒ SC instance) |
| cpt true | Mathlib instance (the cofinite topology is Noetherian); also stated as `TopologyByExample.CofiniteNat.compactSpace` |
| FC | SC ⇒ FC |
| sep, Lin, σc | countable ⇒ … |
| met false | metrizable ⇒ T2 |
| cc, WLC | compact ⇒ … |
| sc | FC ⇒ FU ⇒ sequential; sequential ∧ cc ⇒ sc |
| T0 true | T1⇒T0 |
| T2½ false | T2½⇒T2 |
| reg false | T0 ∧ reg ⇒ T2½ |
| CR false | CR ⇒ reg |
| nor false | T1 ∧ nor ⇒ reg |
| CN, PN false | CN ⇒ nor, PN ⇒ CN |

Note: if the content wants SC as a single asserted value, FC is its consequence; the Lean file proves
FC as the instance and SC from it. Only SC needs to be asserted.

**Results** (all Lean):

- `TopologyByExample.CofiniteNat.nonempty_inter`: two nonempty open sets meet (hyperconnected).
- `TopologyByExample.CofiniteNat.dense_of_infinite`: every infinite subset is dense.
- `TopologyByExample.CofiniteNat.isCompact`: every subset is compact.
- `TopologyByExample.CofiniteNat.connectedSpace`: connected (Mathlib: irreducible, hence connected).
- `TopologyByExample.CofiniteNat.tendsto_of_injective`: an injective sequence converges to every
  point.
- `TopologyByExample.CofiniteNat.eq_of_continuous`: every continuous map to a Hausdorff space is
  constant.
- `TopologyByExample.CofiniteNat.countable`: it is countable.

## 3. A countable Hausdorff space that is not Urysohn

- **File:** `Wip/NonUrysohn.lean`, module `TopologyByExample.Wip.NonUrysohn`.
- **Type:** `TopologyByExample.NonUrysohn`, an inductive type with constructors `pole (i : Bool)`
  (the research's a = `pole false`, b = `pole true`), `mid (n : ℕ)` (the research's c_n) and
  `iso (i : Bool) (n m : ℕ)` (the research's x_{n,m} = `iso false n m`, y_{n,m} = `iso true n m`).
- **Definition:** U is open iff (`pole i ∈ U` ⇒ for all large n and all m, `iso i n m ∈ U`) and
  (`mid n ∈ U` ⇒ for all large m and both i, `iso i n m ∈ U`). Equivalently, basic neighbourhoods:
  `poleNhd i N` = {pole i} ∪ {iso i n m : n ≥ N}; `midNhd n M` = {mid n} ∪ {iso i n m : m ≥ M};
  the `iso` points are isolated (and closed). Proved: `isOpen_iff`, `hasBasis_nhds_pole`,
  `hasBasis_nhds_mid`, `nhds_iso`, `isOpen_singleton_iso`, `isClosed_singleton_iso`.
- **Row:** `11110101000 | 11000000` (as the research note said).

| value | how |
|---|---|
| countable (secondary) | **direct**: instance `TopologyByExample.NonUrysohn.instCountable` |
| SC true | **direct**: instance `TopologyByExample.NonUrysohn.instSecondCountableTopology` (from `instFirstCountableTopology` + countable) |
| T2 true | **direct**: instance `TopologyByExample.NonUrysohn.instT2Space` |
| T2½ false | **direct**: `TopologyByExample.NonUrysohn.not_t25Space` |
| cc false | **direct**: `TopologyByExample.NonUrysohn.not_countablyCompactSpace` (the sequence `mid n` has no cluster point) |
| FC | SC ⇒ FC |
| sep, Lin, σc | countable ⇒ … |
| T0, T1 | T2 ⇒ T1 ⇒ T0 |
| reg false | T0 ∧ reg ⇒ T2½ |
| CR, nor, CN, PN false | CR⇒reg; T1∧nor⇒reg; CN⇒nor; PN⇒CN |
| met false | metrizable ⇒ regular |
| cpt false | compact ⇒ cc |
| sc false | sc ⇒ cc |
| WLC false | T2 ∧ WLC ⇒ regular |

**Results** (all Lean):

- `TopologyByExample.NonUrysohn.closure_inter_closure_nonempty`: the closures of any neighbourhood
  of `pole false` and any neighbourhood of `pole true` meet (both contain `mid n` for all large n;
  `mid_mem_closure_poleNhd`).
- `TopologyByExample.NonUrysohn.eq_of_continuous`: every continuous map to a Urysohn space (e.g. ℝ)
  takes the same value at the two poles. So the space is not functionally Hausdorff either.
- `TopologyByExample.NonUrysohn.exists_mem_nhds_eventually_mid_notMem`: each point has a
  neighbourhood containing `mid n` for at most one n (the `mid` points are closed discrete).

**Check of the research's construction.** The description in `research.md` §2.4 is correct as
written: the space is Hausdorff (pole/pole by sides; `pole i`/`mid k` by `poleNhd i (k+1)` and
`midNhd k 0`; `mid`/`mid` by columns; isolated points by singleton and complement, the singletons
being clopen) and not Urysohn (every closed neighbourhood of either pole contains `mid n` for all
large n). Nothing was changed. Its eleven-property row was also right.

## Notes for integration

- New general instances on Mathlib types: `WithTopology.instCountable`, `WithTopology.instNontrivial`
  (root namespace), and in `TopologyByExample.IndiscreteTopology`: `perfectlyNormalSpace`,
  `preconnectedSpace` (priority 100). `Countable (CofiniteTopology ℕ)` depends on the first, so the
  content's "countable" fact for the cofinite space is `lean: instance` only with that module
  imported. All are upstreamable to Mathlib.
- In this Mathlib `Set` is a structure: sets defined by pattern matching must be written
  `{x | match x with …}`.
- Lean names for content `lean.type`: `WithTopology Bool ⊤`, `CofiniteTopology ℕ`,
  `TopologyByExample.NonUrysohn`.
