# Slice 2 (compactness) research note

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the compactness study it planned is published (`content/slices/compactness.md`). Where it differs from the repository, the repository is right.

Research note prepared by an AI agent (Claude) for planning the second slice, dated 2026-11-29.
It is a working document, not reader-facing content. Arguments tagged **[own]** are the agent's
own and are unverified until formalised.

Source tags: **[ref]** a cited work (Handbook pages are printed page numbers), **[πB]** the π-Base
snapshot in `data/sources/pi-base/`, **[own]** own argument, **[web]** a paper found online (see
Sources at the end).

Slice S2: compact, σ-compact, Lindelöf, countably compact (cc), sequentially compact (sc), weakly
locally compact (WLC, Mathlib's `WeaklyLocallyCompactSpace`), Hausdorff (T2). All unbundled, as in
Mathlib.

Row orders used below:

- **S2 order** (7 columns): compact, σ-compact, Lindelöf, cc, sc, WLC, T2
  (`--properties P16,P17,P18,P19,P20,P23,P3`).
- **Merged order** (11 columns): first countable (FC), second countable (SC), separable,
  Lindelöf, metrizable, T2, compact, σ-compact, cc, sc, WLC
  (`--properties P28,P27,P26,P18,P53,P3,P16,P17,P19,P20,P23`).

Enumerator output (rerun 2026-11-29): S2 has 22 consistent rows, 7 clauses and 8 base rows, all with
π-Base witnesses. The merge S1 ∪ S2 has 88 rows, 17 clauses and 13 base rows, of which three have
no witness: `10100100110` (row A), `10100100111` (row B) and `00110111111` (row C). The scripts
backing the counting claims are in `notes/slice-2/` (see its README).

## Summary

1. Rows A and B are both "separable, first countable, countably compact, noncompact Hausdorff";
   they differ only in WLC. Whether ZFC proves such a space exists is **open** (Nyikos's Problem 1,
   stated for T2). Dropping regularity does not help: first countable, countably compact Hausdorff
   spaces are automatically regular. Examples exist under 𝔱 = ω₁ or 𝔟 = 𝔠, so under CH, under MA,
   and whenever 𝔠 ≤ ℵ₂. No model without them is known.
2. Row C has an easy ZFC witness: the one-point compactification of the Cantor tree. Beware 2^{ω₁}:
   it is sequentially compact iff ω₁ < 𝔰.
3. No ZFC clause is missing. Every one of the 88 rows is realised in a model of CH, so the 17
   clauses are the complete ZFC theory. The only open question is whether ZFC realises A and B.
4. Without A and B, a ZFC library needs **18** base spaces, not 13. Five rows that the tool
   currently obtains as ANDs through A or B need their own witnesses.
5. ω₁^ℕ is a correct and simpler witness for the S2 row that π-Base witnesses only by the altered
   long ray.

## 1. Checking the theory

The definitions match. Mathlib's `CountablyCompactSpace` (every countably generated filter has a
cluster point) agrees with π-Base P19 (countable open covers, or sequences have cluster points).
P20 and P23 agree with `SeqCompactSpace` and `WeaklyLocallyCompactSpace` **[πB P19, P20, P23;
Mathlib `Topology/Compactness/CountablyCompact.lean`]**. Caution: under the weaker
limit-point-compact definition (π-Base P21), FC ∧ cc ⇒ sc fails for non-T1 spaces, so keep
Mathlib's definition.

### The 7 S2 clauses

All hold for arbitrary spaces; none needs a separation axiom **[own; Mathlib names where they
exist]**.

| clause | reason |
|---|---|
| compact ⇒ σ-compact | trivial |
| compact ⇒ cc | `IsCompact.isCountablyCompact` |
| compact ⇒ WLC | Mathlib instance |
| σ-compact ⇒ Lindelöf | Mathlib instance |
| sc ⇒ cc | `IsSeqCompact.isCountablyCompact` |
| Lindelöf ∧ cc ⇒ compact | `LindelofSpace.compactSpace` / `IsLindelof.isCompact` |
| Lindelöf ∧ WLC ⇒ σ-compact | the interiors of the compact neighbourhoods cover; take a countable subcover. Not found in Mathlib; easy |

### The 10 further clauses of the merge

All are true for arbitrary spaces.

| clause | reason |
|---|---|
| SC ⇒ FC; SC ⇒ separable; SC ⇒ Lindelöf | standard; Mathlib instances |
| metrizable ⇒ FC; metrizable ⇒ T2 | standard |
| separable ∧ metrizable ⇒ SC; Lindelöf ∧ metrizable ⇒ SC | standard; Mathlib has the Lindelöf case (`Metrizable/Basic.lean:166`) |
| FC ∧ cc ⇒ sc | `IsCountablyCompact.isSeqCompact` |
| metrizable ∧ cc ⇒ compact | standard |
| SC ∧ T2 ∧ WLC ⇒ metrizable | T2 ∧ WLC ⇒ regular (Mathlib instance via R1), then Urysohn metrization |

### Disguised corollaries

Store the basic fact as the theorem in these three cases:

- **SC ∧ T2 ∧ WLC ⇒ metrizable** is "T2 ∧ WLC ⇒ regular" plus "regular ∧ T0 ∧ SC ⇒ metrizable".
  Suggest **regular** as a secondary property.
- **metrizable ∧ cc ⇒ compact.** The basic fact is **metrizable ∧ sc ⇒ compact** (Mathlib's
  `isCompact_iff_isSeqCompact`). Together with metrizable ⇒ FC and FC ∧ cc ⇒ sc it generates the
  same closure. π-Base reaches the clause by a longer route, through paracompact and metacompact
  (T000012, T000014, T000056, T000107, T000586).
- **FC ∧ cc ⇒ sc** factors as FC ⇒ Fréchet–Urysohn ⇒ sequential (π-Base T000183, T000184) and
  sequential ∧ cc ⇒ sc (T000223; Mathlib instance at `CountablyCompact.lean:223`).

### Is anything missing?

No.

- **S2:** all 22 rows have ZFC witnesses (section 2).
- **Merge:** every row except A and B has a ZFC witness (section 3), and A and B are realised under
  CH. So all 88 rows hold in some model of ZFC, and no further clause is ZFC-provable.

## 2. Base witnesses for S2 (S2 order)

| row | witness | values needing their own proof (the rest follow from the clauses) | Mathlib |
|---|---|---|---|
| 1111110 | Sierpiński (in S1) | compact (finite) | – |
| 0010001 | Sorgenfrey line (in S1); ℕ^ℕ also fits | ¬σ-compact (below) | – |
| 0110001 | ℚ; the K-topology (in S1) has the same S2 row | σ-compact (countable), ¬WLC | `Rat.interior_compact_eq_empty` |
| 0001101 | **ω₁^ℕ** (recommended) | below | ordinal topology |
| 0110011 | discrete ℕ | WLC, ¬compact | trivial |
| 1111011 | **βℕ** as `Ultrafilter ℕ` or `StoneCech ℕ` | ¬sc | compact, T2, dense range |
| 0001111 | **ω₁** as `Set.Iio ω₁` | below | partial |
| 1111111 | one-point space | – | – |

### Sorgenfrey line: ¬σ-compact

**[own]** Every compact set K is countable. For x ∈ K, the open cover {[x,∞)} ∪ {(−∞, x−1/n)} of K
has a finite subcover, so some gap (x−1/n, x) misses K. Pick a rational q_x in that gap; x ↦ q_x is
strictly increasing. A countable union of countable sets cannot be ℝ. ¬WLC and ¬cc then follow from
the clauses.

### ω₁

Mathlib provides `Ordinal.iSup_lt_omega_one`, `countable_Iio_of_lt_omega_one`, `cof_omega_one` and
the order topology on `Ordinal`. `Counterexamples/Omega1Space.lean` only shows that `Iic ω₁` is
compact and that the product is not normal; it says nothing about ω₁ itself.

Proofs **[own]**:

- **FC:** `Iio α` is countable for α < ω₁, so the project's `firstCountableTopology_of_countable_cofinal` applies.
- **cc:** a sequence is bounded by its supremum β < ω₁ and lies in the compact set `Iic β`.
- **¬compact:** the cover by the sets `Iio α` has no finite subcover.
- **WLC:** `Iic α` is a compact open neighbourhood of α.
- **T2:** order topology.
- **¬separable:** a countable set is bounded, so its closure is bounded.
- sc, ¬Lindelöf and the rest follow from the clauses.
- **Caveat:** `Iio ω₁` carries the subspace topology. As an initial segment this equals the order
  topology, but that needs a lemma.

### ω₁^ℕ (product topology)

The proposed sketch is correct, with one step simpler than the closed-copy argument.

- **sc:** a countable product of sequentially compact spaces is sequentially compact, by the
  diagonal argument. It needs no separation axiom, only dependent choice **[ref: Engelking 3.10.35,
  cited by πB P20; van Douwen, Handbook ch. 3, Thm 6.9(a), p. 132, which covers fewer than 𝔱
  factors]**. Not in Mathlib. It fails for 𝔰 many factors (2^𝔰).
- **cc, T2:** follow.
- **¬compact:** the projection onto ω₁ is a continuous surjection.
- **¬WLC** **[own]**: a compact neighbourhood N contains a basic open set that is all of ω₁ in some
  coordinate n. Then π_n(N) is compact and contains ω₁, so ω₁ would be compact.
- **¬Lindelöf:** cc ∧ ¬compact.
- **FC:** countable product of FC spaces.
- **¬separable:** the projection would carry a countable dense set onto one in ω₁.

Alternatives considered:

- **Σ-product in 2^{ω₁}:** correct (ω-bounded and Fréchet–Urysohn), but its sequential compactness
  needs the countable-support argument. Harder.
- **Altered long ray** **[πB S000040; Steen–Seebach #47]:** the long ray ω₁×[0,1) plus a point ∞
  whose neighbourhoods are tails minus the points (α,0). Needs the long line in Lean. Harder.

**Recommend ω₁^ℕ.** It is also a base space in the ZFC merge library (section 3).

### βℕ: ¬sc

**[own]** Use `Ultrafilter ℕ` and its clopen basic sets `{u | A ∈ u}` (`ultrafilter_isOpen_basic`,
`ultrafilter_isClosed_basic`). Suppose pure(n_k) → p with n_k strictly increasing, and let
A = {n_{2k}}. The clopen set given by A or by its complement is a neighbourhood of p, yet the
sequence alternates in and out of it. A few lines. With `StoneCech ℕ`, extend the indicator
function to `Bool` with `stoneCechExtend` instead.

Alternatives:

- **2^𝔠 = ((ℕ→Bool)→Bool):** ¬sc is equally easy (take s_n(x) = x n and pick x alternating on the
  subsequence). But separability needs a Hewitt–Marczewski–Pondiczery argument: maps depending on
  finitely many coordinates of x form a countable dense set **[own]**.
- **[0,1]^[0,1]:** the same separability issue.

**Recommend βℕ:** it is in Mathlib and well known.

## 3. The unwitnessed rows of the merge

### Rows A = `10100100110` and B = `10100100111`

The clauses force sc, ¬Lindelöf, ¬σ-compact, ¬SC and ¬metrizable, so both rows say "separable,
first countable, countably compact, noncompact Hausdorff" (a "Nyikos space"). They differ only in
WLC.

**Regularity.** First countable, countably compact Hausdorff spaces are regular **[ref: Nyikos,
"First countable, countably compact, noncompact spaces", Open Problems in Topology II (E. Pearl
ed., Elsevier 2007), pp. 217–224, §0, citing Alexandroff–Urysohn 1929 and Aull, PAMS 16 (1965)]**.

Check **[own]**: suppose x and a closed set F cannot be separated. For a decreasing local base
(U_n) at x, pick y_n ∈ cl(U_n) ∩ F. The y_n have a cluster point y ∈ F. By Hausdorff, y has a
neighbourhood V disjoint from some U_m, hence from cl(U_m). But every y_n with n ≥ m lies in
cl(U_m), a contradiction.

So the unbundled rows and their regular refinements are the same problem. For the normal
refinement: under PFA every normal such space is compact (Nyikos–Zdomskyy) **[web: as reported in
Bardyla–Nyikos–Zdomskyy, arXiv:2404.09004 (J. Symbolic Logic 2025), Thm 1.2; not checked
further]**.

**Status: open in ZFC.**

- Nyikos 2007, Problem 1 asks for a ZFC example, in the T2 form **[web: author's PDF, read]**.
- Vaughan already lists it as open **[ref: Handbook ch. 12, after Ex. 2.11, p. 575]**.
- It is still open in Bardyla–Zdomskyy (Israel J. Math., arXiv:2007.12171),
  Bardyla–Nyikos–Zdomskyy (JSL 2025) and Bardyla (arXiv:2503.13666, 2025) **[web]**.

**(a) Consistency of existence.**

- Under **𝔱 = ω₁** (which holds under CH), the Franklin–Rajagopalan space, ω plus an ω₁-tower, is
  separable, sequentially compact, locally compact, normal, first countable and noncompact. That is
  row B **[ref: Vaughan, Handbook ch. 12, Ex. 2.11, pp. 574–575, with the 𝔱 = ω₁ remark; van
  Douwen, Handbook ch. 3, Ex. 7.1, p. 133; Franklin–Rajagopalan, Trans. AMS 155 (1971)]**.
- Under **𝔟 = 𝔠** (so under MA), van Douwen's Ostaszewski-style construction gives first
  countable, countably compact, locally compact spaces; the closure of ω is a separable one
  **[ref: van Douwen, Handbook ch. 3, §13, Ex. 13.1, pp. 159–161; Ostaszewski, J. London Math.
  Soc. 14 (1976), under ◇]**.
- Hence examples exist whenever 𝔠 ≤ ℵ₂ **[ref: Nyikos 2007, §4]**.

**(b) Consistency of non-existence: unknown.**

- A model without examples would need 𝔱 > ω₁ and 𝔟 < 𝔠, so 𝔠 ≥ ℵ₃ **[ref: Nyikos 2007, §4]**.
- The Eisworth–Nyikos model (CH, where every first countable, countably compact space is either
  compact or contains ω₁) does not help, since CH already gives examples **[web: their TAMS
  preprint]**.

**A versus B.**

- **B ⇒ A in ZFC [own]:** if Y is a row-B space then Y^ℕ is in row A. FC, separable, sc and T2
  survive countable products, and ¬WLC follows by the projection argument.
- **A without B** amounts to Nyikos 2007, Problem 3(b): a non-ω-bounded first countable cc space
  exists, but every locally compact one is ω-bounded. That consistency question is **open**
  **[own reduction, using that a separable ω-bounded space is compact]**.

**Answer under the owner's rule**, for both rows:

- **(a)** ZFC + CH (or 𝔱 = ω₁, or 𝔟 = 𝔠, or MA). Witnesses: the Franklin–Rajagopalan space for B,
  and its ℕ-th power for A.
- **(b)** No extension proving non-existence is known; this is an open problem (citations above).

### Effect on the Horn/sum structure

- **The clauses stay the same.** The ZFC-provable clauses are exactly the 17. A and B are
  meet-irreducible, and removing them leaves an AND-closed set of 86 rows **[own, checked by
  `notes/slice-2/base.py`]**.
- **A hypothetical extra clause is Horn.** If non-existence were ever proved consistent, the extra
  clause would be FC ∧ separable ∧ cc ∧ T2 ⇒ compact (add ∧ WLC to rule out B alone). No non-Horn
  clause is needed.
- **The base library changes.** Without A and B there are **18** meet-irreducible rows (listed with
  witnesses in `notes/slice-2/zfc_base_rows.csv`; together they generate all 86 rows, checked by
  `closure.py`). The five rows the tool currently obtains as ANDs through A or B are below.

| row | witness | notes |
|---|---|---|
| `10000100111` | ω₁ | |
| `10000100110` | ω₁^ℕ | |
| `10100100001` | Cantor tree space T | see row C below |
| `10100000111` | ω₁ plus one point * whose open sets are {*} ∪ U, U open | * is dense, so separable; FC, cc, noncompact; not T2; WLC matches ω₁ **[own]** |
| `10100000110` | ω₁^ℕ plus a dense open point, as above | π-Base's "join of cofinite and left-ray topologies on ω₁" is an alternative |
| `00100100111` | FR × C | FR: the **ZFC** Franklin–Rajagopalan space; C: the Cantor-tree compactification |
| `00100100110` | FR^ℕ × C | |

About FR in the last two rows:

- FR is built from a tower of regular uncountable type; such towers exist in ZFC **[ref: van
  Douwen Ex. 7.1 via Thm 3.6; Vaughan Ex. 2.11]**.
- FR alone will not do: it is first countable iff 𝔱 = ω₁. Multiplying by C forces ¬FC.
- No ZFC example of a separable, sc, noncompact Hausdorff space avoiding towers was found. This
  structure is unavoidable in some form: a separable ω-bounded space is compact, so any such space
  has a countable set with noncompact closure **[own]**.

**Recommendation:** use the 18-space ZFC library, plus CH-conditional witnesses for A and B stated
as theorems with the hypothesis `Cardinal.mk ℝ = ℵ₁`.

### Row C = `00110111111`: ZFC example

**[own; Ψ-space folklore]** Let T be the **Cantor tree**. Its points are the finite binary strings
(`List Bool`, isolated) and the branches (`ℕ → Bool`). A branch b has the basic neighbourhoods
{b} ∪ {b|n : n ≥ m}. T is Mrówka's Ψ-space for the almost disjoint family of branches. It is
locally compact Hausdorff, so `OnePoint T` is compact and T2 (Mathlib instance).

`OnePoint T` has row C:

- **Separable:** the nodes are dense.
- **Sequentially compact:**
  - infinitely many distinct branches converge to ∞, since a compact subset of T contains only
    finitely many branches;
  - given infinitely many nodes, either some branch has infinitely many of them as initial segments,
    and they converge to that branch, or every branch has finitely many, and they converge to ∞;
  - no König-type lemma is needed.
- **Not FC at ∞:** a countable family of compact sets meets only countably many branches. Pick
  another branch b. The complement of {b} ∪ {b|n} is a neighbourhood of ∞ containing none of the
  countably many candidate basic neighbourhoods.

T itself witnesses `10100100001`.

**The trap.** 2^{ω₁} is separable, compact and not FC, but it is sequentially compact iff
ω₁ < 𝔰 **[ref: van Douwen, Thm 6.1, p. 129: 𝔰 = min{κ : 2^κ not sc}]**. So it fails under CH and
works under MA + ¬CH.

## 4. Grid (merged order)

Values marked * need their own argument; the rest follow from the clauses plus the known values.

### S1 spaces

| space | row | values needing an argument |
|---|---|---|
| one-point space | `11111111111` | – |
| Sierpiński | `11110011111` | compact* (finite) |
| discrete ℝ | `10001100001` | WLC* |
| K-topology | `11110101000` | σ-compact*: ℝ_K∖{0} has the Euclidean topology, so it is σ-compact; add {0}. ¬WLC follows from SC ∧ T2 ∧ WLC ⇒ metrizable |
| Sorgenfrey line | `10110100000` | ¬σ-compact* only (compact sets countable) |
| Sorgenfrey plane | `10100100000` | ¬cc*: an infinite closed discrete subset of the antidiagonal (existing `not_countableExtent_prod` plus cc ⇒ countable extent). ¬WLC*: WLC passes to factors through the open projections, and the line is not WLC |
| lexicographic square | `10010111111` | everything follows |
| Arens–Fort | `00110101000` | σ-compact* (countable). ¬WLC*: one point from each column of a neighbourhood of the base point gives an infinite closed discrete subset |

S2-order rows of the S1 spaces: one-point space 1111111, Sierpiński 1111110, discrete ℝ 0000011,
K-topology 0110001, Sorgenfrey line 0010001, Sorgenfrey plane 0000001, lexicographic square 1111111,
Arens–Fort 0110001.

### New spaces

| space | row | values needing an argument |
|---|---|---|
| discrete ℕ | `11111101001` | WLC*, ¬compact* |
| ℚ | `11111101000` | σ-compact*, ¬WLC* |
| ℕ^ℕ (witness for the old ℝ^ω row) | `11111100000` | ¬σ-compact* only: compact sets K_n have finite projections, bounded by some f_n; then g(n) = f_n(n)+1 lies in no K_n |
| βℕ | `00110111101` | separable*, ¬sc* |
| double arrow `unitInterval ×ₗ Bool` (chosen over Helly space) | `10110111111` | compact* (the project's ProdLex complete-order instance); FC* (the existing lemma assumes a densely ordered second factor, so it needs a variant for `Bool`); separable* and ¬SC* (adapt Mathlib's `Counterexamples/SeparableNotSecondCountable.lean` for `ℝ ×ₗ Bool`) |
| Cantor-tree compactification | `00110111111` | T2, separable*, sc*, ¬FC* |
| ω₁ | `10000100111` | FC*, ¬separable*, ¬compact*, cc*, WLC* |
| ω₁^ℕ | `10000100110` | ¬separable*, sc*, ¬WLC*, ¬compact* |
| Cantor tree | `10100100001` | ¬Lindelöf* (2^ℕ is an uncountable closed discrete set) |
| FR (CH) / FR^ℕ (CH) | B / A | section 3 |

Unsure: whether π-Base's altered long ray is first countable at ∞. Probably not, but it no longer
matters.

## 5. Secondary properties and theorems S2 would use

- **Regular**, with T2 ∧ WLC ⇒ regular and FC ∧ cc ∧ T2 ⇒ regular.
- **Sequential and Fréchet–Urysohn**, with FC ⇒ Fréchet–Urysohn ⇒ sequential and sequential ∧ cc ⇒ sc.
- **Countable**, with countable ⇒ σ-compact.
- **Has an infinite closed discrete subset**, with ⇒ ¬cc; and cc ⇒ countable extent (links to the
  existing `CountableExtent`).
- **All compact subsets countable**, for the Sorgenfrey line.
- **Products:**
  - countable products of sc spaces are sc;
  - an infinite product of noncompact spaces is not WLC (Engelking 3.3.13 form);
  - WLC passes to factors and to open continuous images (`IsOpenQuotientMap.weaklyLocallyCompactSpace`);
  - compact, cc and separable pass to continuous images.
- **Order topologies:**
  - a complete linear order is compact (exists);
  - a compact linear order is sc, via monotone subsequences;
  - **well order of uncountable cofinality**: cc, not compact, and not separable when countable
    subsets are bounded.
- **Metrizable ∧ sc ⇒ compact.**
- **ω-bounded**, with separable ∧ ω-bounded ⇒ compact (explains why towers are needed).
- **Contains a copy of βℕ** ⇒ ¬sc: sc is closed-hereditary, and a compact copy is closed in a T2 space.
- **One-point extensions:** `OnePoint` of a locally compact T2 space; the dense-open-point extension.
- Not needed: pseudocompact, countable tightness.

## 6. Risks and effort

Hardest first:

1. **CH-conditional FR space for A and B:** an ω₁-tower built by recursion over an enumeration of
   [ω]^ω, then its topology, local compactness and sequential compactness. Hard.
2. **ZFC FR space from a maximal tower**, needed for `00100100111` and `00100100110` if a
   ZFC-complete library is wanted. Its local compactness and sequential compactness are hard.
3. **Cantor tree and its `OnePoint`:** a custom neighbourhood basis, sequential compactness, ¬FC. Medium.
4. **Countable products of sc spaces** (diagonal argument). Medium.
5. **Double arrow:** the FC variant and the adapted Mathlib ¬SC proof. Medium-low.
6. **Sorgenfrey line ¬σ-compact.** Medium-low.
7. **ω₁ basics:** universe and subtype friction with `Iio ω₁`. Low-medium.
8. **βℕ ¬sc; ℕ^ℕ ¬σ-compact.** Low.

**Property list: keep the agreed list.**

- Swapping WLC for `LocallyCompactSpace` changes nothing for T2 spaces. It makes non-T2 spaces such
  as Sierpiński messier and loses the clean clause Lindelöf ∧ WLC ⇒ σ-compact.
- First countable is already in the merge, and it is FC that brings in Nyikos's problem. S2 alone has
  no set-theoretic issue.
- If the owner wants a merge with no open rows, dropping separable or first countable from the merge
  would avoid it.

## Sources

- Handbook of Set-Theoretic Topology (Kunen, Vaughan eds., 1984): van Douwen, "The integers and
  topology" (ch. 3: Thms 6.1, 6.9; Ex. 7.1; §13), and Vaughan, "Countably compact and sequentially
  compact spaces" (ch. 12: Ex. 2.11, p. 575 and Notes). Local copy in `references/`; text cache in
  `work/refs/handbook-set-theoretic-topology/`.
- Engelking, *General Topology*, 3.10.35 (as cited by π-Base P20) and 3.3.13.
- P. Nyikos, "First countable, countably compact, noncompact spaces", Open Problems in Topology II
  (2007), pp. 217–224: <https://people.math.sc.edu/nyikos/1000.pdf>
- T. Eisworth, P. Nyikos, "First countable, countably compact spaces and the continuum hypothesis"
  (TAMS preprint): <https://people.math.sc.edu/nyikos/finalclosed.pdf>
- S. Bardyla, P. Nyikos, L. Zdomskyy, "Countably compact extensions and cardinal characteristics of
  the continuum", arXiv:2404.09004 (JSL 2025): <https://arxiv.org/html/2404.09004v2>
- S. Bardyla, L. Zdomskyy, "On regular separable countably compact ℝ-rigid spaces",
  arXiv:2007.12171: <https://arxiv.org/abs/2007.12171v1>
- S. Bardyla, "Countably compact inverse semigroups and Nyikos' problem", arXiv:2503.13666:
  <https://arxiv.org/abs/2503.13666>
- Franklin, Rajagopalan, "Some examples in topology", Trans. AMS 155 (1971); Ostaszewski,
  J. London Math. Soc. (2) 14 (1976). Cited via the Handbook; not read directly.
