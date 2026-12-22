/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import Mathlib.Tactic.TypeStar

/-!
# Kunen's 1981 CH ccc, perfectly normal, non-metrizable Corson compactum

Under the Continuum Hypothesis (`Cardinal.continuum.{0} = Cardinal.aleph 1`), we construct Kunen's
1981 zero-dimensional compact Hausdorff L-space (`KunenChCorson.Space h : Type`), realized as a
closed subspace of `(ℕ → Bool) × (OmegaOne → Bool)` via a transfinite projective system of
closed sets `Y α` equipped with strictly positive finitely additive clopen probability contents
`ν α` and their elementary Carathéodory outer measures `μ* α`.

## Construction overview

Starting from the Cantor space `Y ⊥ = (ℕ → Bool)` with fair coin content `ν ⊥`, at each stage
`α : OmegaOne` we maintain a closed set `Y α` depending only on `ℕ` and coordinates `< α`, and a
coherent finitely additive clopen probability content `ν α` whose support is exactly `Y α`. Using
`CH`, we enumerate all closed sets depending on coordinates `< γ` (`γ < ω₁`) cofinally along
`OmegaOne`. At stage `α`, letting `N α` be the countable union of all earlier scheduled closed sets
of outer measure `0`:

* If the scheduled closed set `F α` has positive outer measure `μ* α F α > 0`, we pick a nonempty
  closed subset `C α ⊆ (Y α ∩ F α) \ N α` such that every clopen neighbourhood meeting `C α`
  intersects `C α` in positive outer measure, set
  `Y (succ α) = (Y α ∩ {x.2 α = false}) ∪ (C α ∩ {x.2 α = true})`, and split the weight on `C α`
  equally between the `false` and `true` branches.
* If `μ* α F α = 0`, we set `C α = ∅` so every point takes `false` at coordinate `α`.
* At limit stages `λ`, we take the intersection `Y λ = ⋂ β < λ, Y β` with the unique coherent
  clopen content `ν λ`.

## Main results

The inverse limit `KunenChCorson.Space h := ⋂ α, Y α` satisfies all 28 properties of the Compact
Hausdorff spaces study:

* **True:** compact, Hausdorff, nonempty, nontrivial, cardinality `≤ 𝔠`, weight `≤ 𝔠`, ccc,
  first countable, Fréchet–Urysohn, sequential, countably tight, radial, sequentially compact,
  has a nontrivial convergent sequence, hereditarily Lindelöf, perfectly normal (`T₆*`),
  hereditarily paracompact, completely normal, zero-dimensional, **Corson compact**.
* **False:** finite, countable, metrizable, separable, contains `βℕ`, hereditarily separable,
  scattered, extremally disconnected, F-space, linearly orderable, dyadic, Eberlein compact,
  connected.

In particular, paired with `maAlephOne_corsonCompact_ccc_metrizable`, this establishes the ZFC
independence of `CorsonCompactSpace ∧ CCC ∧ ¬MetrizableSpace`, and also witnesses
`PerfectlyNormalSpace ∧ ZeroDimensionalSpace ∧ ¬LinearlyOrderable`.

## References

* K. Kunen, *A compact L-space under CH*, Topology Appl. 12 (1981), no. 3, 283–287.
* R. J. Gardner and W. F. Pfeffer, *Borel measures*, in *Handbook of Set-Theoretic Topology*
  (K. Kunen, J. E. Vaughan, eds.), North-Holland, 1984, Chapter 22, §5.10.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Order Filter Topology TopologicalSpace Function
open scoped Cardinal Ordinal

namespace TopologyByExample.KunenChCorson

/-- The Continuum Hypothesis (`𝔠 = ℵ₁`), matching `content/axioms/ch.md`. -/
abbrev ContinuumHypothesis : Prop :=
  Cardinal.continuum.{0} = Cardinal.aleph 1

/-! ### Ambient space, agreement, saturation, and countable clopen bases -/

/-- The Cantor space `ℕ → Bool`. -/
private abbrev Cantor : Type := ℕ → Bool

/-- The ambient compact zero-dimensional cube `(ℕ → Bool) × (OmegaOne → Bool)` (`Type 0`). -/
private abbrev Ambient : Type := Cantor × (OmegaOne → Bool)

/-- Two points of `Ambient` agree on `Cantor` and on all coordinates strictly below `α`. -/
private def Agree (α : OmegaOne) (x y : Ambient) : Prop :=
  x.1 = y.1 ∧ ∀ ξ < α, x.2 ξ = y.2 ξ

/-- A subset of `Ambient` depends only on `Cantor` and coordinates strictly below `α`. -/
private def SatBelow (α : OmegaOne) (S : Set Ambient) : Prop :=
  ∀ ⦃x y : Ambient⦄, Agree α x y → (x ∈ S ↔ y ∈ S)

/-- A clopen subset of `Ambient` saturated below `α`. -/
private def IsClopenBelow (α : OmegaOne) (S : Set Ambient) : Prop :=
  IsClopen S ∧ SatBelow α S

/-- Pad `x` with `false` at all coordinates `≥ α`. -/
private def truncate (α : OmegaOne) (x : Ambient) : Ambient :=
  (x.1, fun ξ ↦ if ξ < α then x.2 ξ else false)

private theorem agree_refl (α : OmegaOne) (x : Ambient) : Agree α x x :=
  ⟨rfl, fun _ _ ↦ rfl⟩

private theorem agree_symm {α : OmegaOne} {x y : Ambient} (h : Agree α x y) : Agree α y x :=
  ⟨h.1.symm, fun ξ hξ ↦ (h.2 ξ hξ).symm⟩

private theorem agree_trans {α : OmegaOne} {x y z : Ambient}
    (h1 : Agree α x y) (h2 : Agree α y z) : Agree α x z :=
  ⟨h1.1.trans h2.1, fun ξ hξ ↦ (h1.2 ξ hξ).trans (h2.2 ξ hξ)⟩

private theorem agree_mono {β α : OmegaOne} (hβα : β ≤ α) {x y : Ambient}
    (h : Agree α x y) : Agree β x y :=
  ⟨h.1, fun ξ hξ ↦ h.2 ξ (lt_of_lt_of_le hξ hβα)⟩

private theorem agree_truncate (α : OmegaOne) (x : Ambient) : Agree α (truncate α x) x :=
  ⟨rfl, fun ξ hξ ↦ by simp only [truncate, Bool.ite_false_right, hξ, decide_true, Bool.true_and]⟩

private theorem satBelow_mono {β α : OmegaOne} (hβα : β ≤ α) {S : Set Ambient}
    (hS : SatBelow β S) : SatBelow α S :=
  fun _ _ hxy ↦ hS (agree_mono hβα hxy)

private theorem isClopenBelow_mono {β α : OmegaOne} (hβα : β ≤ α) {S : Set Ambient}
    (hS : IsClopenBelow β S) : IsClopenBelow α S :=
  ⟨hS.1, satBelow_mono hβα hS.2⟩

private theorem satBelow_empty (α : OmegaOne) : SatBelow α ∅ :=
  fun _ _ _ ↦ Iff.rfl

private theorem satBelow_univ (α : OmegaOne) : SatBelow α Set.univ :=
  fun _ _ _ ↦ Iff.rfl

private theorem satBelow_compl {α : OmegaOne} {S : Set Ambient} (hS : SatBelow α S) :
    SatBelow α Sᶜ :=
  fun _ _ hxy ↦ not_congr (hS hxy)

private theorem satBelow_union {α : OmegaOne} {S T : Set Ambient}
    (hS : SatBelow α S) (hT : SatBelow α T) : SatBelow α (S ∪ T) :=
  fun _ _ hxy ↦ or_congr (hS hxy) (hT hxy)

private theorem satBelow_inter {α : OmegaOne} {S T : Set Ambient}
    (hS : SatBelow α S) (hT : SatBelow α T) : SatBelow α (S ∩ T) :=
  fun _ _ hxy ↦ and_congr (hS hxy) (hT hxy)

private theorem satBelow_sdiff {α : OmegaOne} {S T : Set Ambient}
    (hS : SatBelow α S) (hT : SatBelow α T) : SatBelow α (S \ T) :=
  satBelow_inter hS (satBelow_compl hT)

private theorem satBelow_iUnion {α : OmegaOne} {ι : Sort*} {S : ι → Set Ambient}
    (hS : ∀ i, SatBelow α (S i)) : SatBelow α (⋃ i, S i) :=
  fun _ _ hxy ↦ by
    simp only [mem_iUnion]
    exact exists_congr fun i ↦ hS i hxy

private theorem satBelow_iInter {α : OmegaOne} {ι : Sort*} {S : ι → Set Ambient}
    (hS : ∀ i, SatBelow α (S i)) : SatBelow α (⋂ i, S i) :=
  fun _ _ hxy ↦ by
    simp only [mem_iInter]
    exact forall_congr' fun i ↦ hS i hxy

private theorem isClopenBelow_empty (α : OmegaOne) : IsClopenBelow α ∅ :=
  ⟨isClopen_empty, satBelow_empty α⟩

private theorem isClopenBelow_univ (α : OmegaOne) : IsClopenBelow α Set.univ :=
  ⟨isClopen_univ, satBelow_univ α⟩

private theorem isClopenBelow_compl {α : OmegaOne} {S : Set Ambient} (hS : IsClopenBelow α S) :
    IsClopenBelow α Sᶜ :=
  ⟨hS.1.compl, satBelow_compl hS.2⟩

private theorem isClopenBelow_union {α : OmegaOne} {S T : Set Ambient}
    (hS : IsClopenBelow α S) (hT : IsClopenBelow α T) : IsClopenBelow α (S ∪ T) :=
  ⟨hS.1.union hT.1, satBelow_union hS.2 hT.2⟩

private theorem isClopenBelow_inter {α : OmegaOne} {S T : Set Ambient}
    (hS : IsClopenBelow α S) (hT : IsClopenBelow α T) : IsClopenBelow α (S ∩ T) :=
  ⟨hS.1.inter hT.1, satBelow_inter hS.2 hT.2⟩

private theorem isClopenBelow_sdiff {α : OmegaOne} {S T : Set Ambient}
    (hS : IsClopenBelow α S) (hT : IsClopenBelow α T) : IsClopenBelow α (S \ T) :=
  isClopenBelow_inter hS (isClopenBelow_compl hT)

private theorem isClopenBelow_biUnion_finset {α : OmegaOne} {ι : Type*} (F : Finset ι)
    {S : ι → Set Ambient} (hS : ∀ i ∈ F, IsClopenBelow α (S i)) :
    IsClopenBelow α (⋃ i ∈ F, S i) := by
  classical
  induction F using Finset.induction_on with
  | empty => simpa only [Finset.notMem_empty, iUnion_of_empty,
      iUnion_empty] using isClopenBelow_empty α
  | insert a s has ih =>
    rw [Finset.set_biUnion_insert]
    exact isClopenBelow_union (hS a (Finset.mem_insert_self a s))
      (ih fun i hi ↦ hS i (Finset.mem_insert_of_mem hi))

/-- The `b`-slice of a subset of `Ambient` at coordinate `α`. -/
private def slice (α : OmegaOne) (b : Bool) (S : Set Ambient) : Set Ambient :=
  {x : Ambient | (x.1, Function.update x.2 α b) ∈ S}

private theorem continuous_updateCoord (α : OmegaOne) (b : Bool) :
    Continuous (fun x : Ambient ↦ (x.1, Function.update x.2 α b)) := by
  refine continuous_fst.prodMk (continuous_pi fun ξ ↦ ?_)
  by_cases h : ξ = α
  · subst h
    simpa only [Function.update_self] using (continuous_const : Continuous fun _ : Ambient ↦ b)
  · simp_rw [Function.update_of_ne h]
    exact (continuous_apply ξ).comp continuous_snd

private theorem isClopen_slice (α : OmegaOne) (b : Bool) {S : Set Ambient} (hS : IsClopen S) :
    IsClopen (slice α b S) :=
  hS.preimage (continuous_updateCoord α b)

private theorem satBelow_slice {α : OmegaOne} (b : Bool) {S : Set Ambient}
    (hS : SatBelow (Order.succ α) S) : SatBelow α (slice α b S) := by
  intro x y hxy
  apply hS
  refine ⟨hxy.1, fun ξ hξ ↦ ?_⟩
  rcases eq_or_lt_of_le (Order.le_of_lt_succ hξ) with rfl | hlt
  · simp only [update_self]
  · simp only [Function.update_of_ne (ne_of_lt hlt), hxy.2 ξ hlt]

private theorem isClopenBelow_slice {α : OmegaOne} (b : Bool) {S : Set Ambient}
    (hS : IsClopenBelow (Order.succ α) S) : IsClopenBelow α (slice α b S) :=
  ⟨isClopen_slice α b hS.1, satBelow_slice b hS.2⟩

private theorem slice_eq_self {α : OmegaOne} (b : Bool) {S : Set Ambient} (hS : SatBelow α S) :
    slice α b S = S := by
  ext x
  apply hS
  refine ⟨rfl, fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _⟩

private theorem slice_empty (α : OmegaOne) (b : Bool) : slice α b ∅ = ∅ := rfl

private theorem slice_univ (α : OmegaOne) (b : Bool) : slice α b Set.univ = Set.univ := rfl

private theorem slice_union (α : OmegaOne) (b : Bool) (S T : Set Ambient) :
    slice α b (S ∪ T) = slice α b S ∪ slice α b T := rfl

private theorem slice_disjoint (α : OmegaOne) (b : Bool) {S T : Set Ambient}
    (h : Disjoint S T) : Disjoint (slice α b S) (slice α b T) :=
  h.preimage _

/-- A finite cylinder in `Ambient` fixing finitely many coordinates in `ℕ` and `OmegaOne`. -/
private def cyl (I : Finset (ℕ × Bool)) (J : Finset (OmegaOne × Bool)) : Set Ambient :=
  {x : Ambient | (∀ p ∈ I, x.1 p.1 = p.2) ∧ (∀ q ∈ J, x.2 q.1 = q.2)}

private theorem isClopen_cyl (I : Finset (ℕ × Bool)) (J : Finset (OmegaOne × Bool)) :
    IsClopen (cyl I J) := by
  have hEq : cyl I J =
      (⋂ p ∈ I, (fun x : Ambient ↦ x.1 p.1) ⁻¹' {p.2}) ∩
      (⋂ q ∈ J, (fun x : Ambient ↦ x.2 q.1) ⁻¹' {q.2}) := by
    ext x; simp only [cyl, Prod.forall, Bool.forall_bool, mem_ofPred_eq, mem_inter_iff, mem_iInter,
        mem_preimage, mem_singleton_iff]
  rw [hEq]
  refine (I.finite_toSet.isClopen_biInter fun p _ ↦ ?_).inter
    (J.finite_toSet.isClopen_biInter fun q _ ↦ ?_)
  · exact (isClopen_discrete _).preimage ((continuous_apply p.1).comp continuous_fst)
  · exact (isClopen_discrete _).preimage ((continuous_apply q.1).comp continuous_snd)

private theorem satBelow_cyl {α : OmegaOne} (I : Finset (ℕ × Bool)) (J : Finset (OmegaOne × Bool))
    (hJ : ∀ q ∈ J, q.1 < α) : SatBelow α (cyl I J) := by
  intro x y hxy
  simp only [cyl, mem_ofPred_eq]
  exact and_congr (forall₂_congr fun p _ ↦ by rw [hxy.1])
    (forall₂_congr fun q hq ↦ by rw [hxy.2 q.1 (hJ q hq)])

/-- Every open neighbourhood of `x` in `Ambient` contains a basic cylinder around `x`. -/
private theorem exists_cyl_subset {x : Ambient} {U : Set Ambient} (hUo : IsOpen U) (hxU : x ∈ U) :
    ∃ (I : Finset ℕ) (J : Finset OmegaOne),
      cyl (I.image fun n ↦ (n, x.1 n)) (J.image fun ξ ↦ (ξ, x.2 ξ)) ⊆ U := by
  classical
  rw [isOpen_prod_iff] at hUo
  obtain ⟨U₁, U₂, hU₁o, hU₂o, hx₁, hx₂, hprod⟩ := hUo x.1 x.2 hxU
  obtain ⟨I, u₁, hu₁, hIu₁⟩ := isOpen_pi_iff.1 hU₁o x.1 hx₁
  obtain ⟨J, u₂, hu₂, hJu₂⟩ := isOpen_pi_iff.1 hU₂o x.2 hx₂
  refine ⟨I, J, fun y ⟨hyI, hyJ⟩ ↦ hprod ⟨hIu₁ fun n hn ↦ ?_, hJu₂ fun ξ hξ ↦ ?_⟩⟩
  · have hyn : y.1 n = x.1 n := hyI (n, x.1 n) (Finset.mem_image_of_mem _ hn)
    rw [hyn]
    exact (hu₁ n hn).2
  · have hyξ : y.2 ξ = x.2 ξ := hyJ (ξ, x.2 ξ) (Finset.mem_image_of_mem _ hξ)
    rw [hyξ]
    exact (hu₂ ξ hξ).2

/-- Every open neighbourhood of `x` saturated below `α` contains a basic cylinder below `α`. -/
private theorem exists_cyl_below_subset {α : OmegaOne} {x : Ambient} {U : Set Ambient}
    (hUo : IsOpen U) (hUsat : SatBelow α U) (hxU : x ∈ U) :
    ∃ (I : Finset ℕ) (J : Finset (Iio α)),
      cyl (I.image fun n ↦ (n, x.1 n)) (J.image fun ξ ↦ (ξ.val, x.2 ξ.val)) ⊆ U := by
  classical
  obtain ⟨I, J₀, hsub⟩ := exists_cyl_subset hUo hxU
  let J : Finset (Iio α) :=
    J₀.attach.biUnion fun ξ ↦ if h : ξ.val < α then {⟨ξ.val, h⟩} else ∅
  refine ⟨I, J, fun y ⟨hyI, hyJ⟩ ↦ ?_⟩
  let z : Ambient := (y.1, fun ξ ↦ if ξ < α then y.2 ξ else x.2 ξ)
  have hzy : Agree α z y := ⟨rfl, fun ξ hξ ↦ by simp only [hξ, ↓reduceIte, z]⟩
  rw [← hUsat hzy]
  refine hsub ⟨hyI, fun q hq ↦ ?_⟩
  rcases Finset.mem_image.1 hq with ⟨ξ, hξJ₀, rfl⟩
  dsimp only [z]
  split_ifs with hlt
  · exact hyJ (ξ, x.2 ξ) (Finset.mem_image.2 ⟨⟨ξ, hlt⟩,
      Finset.mem_biUnion.2 ⟨⟨ξ, hξJ₀⟩, Finset.mem_attach _ _, by simp [hlt]⟩, rfl⟩)
  · rfl

/-- At a limit stage `λ`, every `IsClopenBelow λ` set is already `IsClopenBelow β` for some
`β < λ`. -/
private theorem exists_lt_isClopenBelow_of_isSuccLimit {lam : OmegaOne} (hlim : IsSuccLimit lam)
    {C : Set Ambient} (hC : IsClopenBelow lam C) :
    ∃ β < lam, IsClopenBelow β C := by
  classical
  have hcov : ∀ x : C, ∃ (I : Finset ℕ) (J : Finset (Iio lam)),
      cyl (I.image fun n ↦ (n, x.val.1 n)) (J.image fun ξ ↦ (ξ.val, x.val.2 ξ.val)) ⊆ C :=
    fun x ↦ exists_cyl_below_subset hC.1.isOpen hC.2 x.property
  choose I J hIJ using hcov
  let U : C → Set Ambient := fun x ↦
    cyl ((I x).image fun n ↦ (n, x.val.1 n)) ((J x).image fun ξ ↦ (ξ.val, x.val.2 ξ.val))
  have hUopen : ∀ x : C, IsOpen (U x) := fun x ↦ (isClopen_cyl _ _).isOpen
  have hCcov : C ⊆ ⋃ x : C, U x := fun x hx ↦
    mem_iUnion.2 ⟨⟨x, hx⟩, ⟨by intro p hp; rcases Finset.mem_image.1 hp with ⟨n, _, rfl⟩; rfl,
      by intro q hq; rcases Finset.mem_image.1 hq with ⟨ξ, _, rfl⟩; rfl⟩⟩
  obtain ⟨F, hF⟩ := hC.1.isClosed.isCompact.elim_finite_subcover U hUopen hCcov
  let allCoords : Finset (Iio lam) := F.biUnion J
  have hlam_pos : ⊥ < lam := lt_of_le_of_ne bot_le (Ne.symm fun h ↦ hlim.not_isMin (h ▸ isMin_bot))
  let m : OmegaOne := allCoords.sup Subtype.val
  have hm_lt : m < lam := (Finset.sup_lt_iff hlam_pos).2 fun ξ _ ↦ ξ.property
  let β : OmegaOne := Order.succ m
  have hβ_lt : β < lam := hlim.succ_lt hm_lt
  refine ⟨β, hβ_lt, hC.1, fun x y hxy ↦ ?_⟩
  have hdir : ∀ {a b : Ambient}, Agree β a b → a ∈ C → b ∈ C := by
    intro a b hab haC
    obtain ⟨c, hcF, hac⟩ := mem_iUnion₂.1 (hF haC)
    refine hIJ c ⟨?_, ?_⟩
    · intro p hp
      rw [← hab.1]
      exact hac.1 p hp
    · intro q hq
      rcases Finset.mem_image.1 hq with ⟨ξ, hξJ, rfl⟩
      have hξm : ξ.val ≤ m :=
        Finset.le_sup (f := Subtype.val) (Finset.mem_biUnion.2 ⟨c, hcF, hξJ⟩)
      rw [← hab.2 ξ.val (Order.lt_succ_of_le hξm)]
      exact hac.2 (ξ.val, c.val.2 ξ.val) (Finset.mem_image_of_mem _ hξJ)
  exact ⟨hdir hxy, hdir (agree_symm hxy)⟩

/-- Surjective enumeration of all finite cylinder specifications strictly below `α`. -/
private def enumCylSpec (α : OmegaOne) : ℕ → Finset (ℕ × Bool) × Finset (Iio α × Bool) :=
  let : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  let : Nonempty (Finset (ℕ × Bool) × Finset (Iio α × Bool)) := ⟨(∅, ∅)⟩
  Classical.choose (exists_surjective_nat (Finset (ℕ × Bool) × Finset (Iio α × Bool)))

private theorem enumCylSpec_surjective (α : OmegaOne) : Surjective (enumCylSpec α) := by
  let : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  let : Nonempty (Finset (ℕ × Bool) × Finset (Iio α × Bool)) := ⟨(∅, ∅)⟩
  exact Classical.choose_spec (exists_surjective_nat (Finset (ℕ × Bool) × Finset (Iio α × Bool)))

/-- A fixed countable clopen basis for all open subsets of `Ambient` saturated below `α`. -/
private def basisBelow (α : OmegaOne) (n : ℕ) : Set Ambient :=
  cyl (enumCylSpec α n).1 ((enumCylSpec α n).2.image fun q ↦ (q.1.val, q.2))

private theorem isClopenBelow_basisBelow (α : OmegaOne) (n : ℕ) :
    IsClopenBelow α (basisBelow α n) := by
  refine ⟨isClopen_cyl _ _, satBelow_cyl _ _ ?_⟩
  intro q hq
  rcases Finset.mem_image.1 hq with ⟨p, _, rfl⟩
  exact p.1.property

private theorem exists_basisBelow_subset {α : OmegaOne} {x : Ambient} {U : Set Ambient}
    (hUo : IsOpen U) (hUsat : SatBelow α U) (hxU : x ∈ U) :
    ∃ n : ℕ, x ∈ basisBelow α n ∧ basisBelow α n ⊆ U := by
  classical
  obtain ⟨I, J, hsub⟩ := exists_cyl_below_subset hUo hUsat hxU
  let p : Finset (ℕ × Bool) × Finset (Iio α × Bool) :=
    (I.image fun n ↦ (n, x.1 n), J.image fun ξ ↦ (ξ, x.2 ξ.val))
  obtain ⟨n, hn⟩ := enumCylSpec_surjective α p
  have hEq : basisBelow α n =
      cyl (I.image fun k ↦ (k, x.1 k)) (J.image fun ξ ↦ (ξ.val, x.2 ξ.val)) := by
    dsimp only [basisBelow]
    rw [hn]
    congr 1
    ext ⟨ξ, b⟩
    simp only [p, Finset.mem_image]
    constructor
    · rintro ⟨⟨a, b'⟩, ⟨ξ', hξ', hEq'⟩, hEq''⟩
      cases hEq'
      cases hEq''
      exact ⟨a, hξ', rfl⟩
    · rintro ⟨ξ', hξ', hEq'⟩
      cases hEq'
      exact ⟨(ξ', x.2 ξ'.val), ⟨ξ', hξ', rfl⟩, rfl⟩
  refine ⟨n, ?_, hEq.symm ▸ hsub⟩
  rw [hEq]
  refine ⟨?_, ?_⟩
  · intro q hq; rcases Finset.mem_image.1 hq with ⟨k, _, rfl⟩; rfl
  · intro q hq; rcases Finset.mem_image.1 hq with ⟨ξ, _, rfl⟩; rfl

/-- Closed subset of `Ambient` saturated below `γ` decoded from `S : Set ℕ`. -/
private def closedFromCode (γ : OmegaOne) (S : Set ℕ) : Set Ambient :=
  (⋃ n ∈ S, basisBelow γ n)ᶜ

private theorem isClosed_closedFromCode (γ : OmegaOne) (S : Set ℕ) :
    IsClosed (closedFromCode γ S) :=
  (isOpen_biUnion fun n _ ↦ (isClopenBelow_basisBelow γ n).1.isOpen).isClosed_compl

private theorem satBelow_closedFromCode (γ : OmegaOne) (S : Set ℕ) :
    SatBelow γ (closedFromCode γ S) :=
  satBelow_compl (satBelow_iUnion fun n ↦ satBelow_iUnion fun _ ↦ (isClopenBelow_basisBelow γ n).2)

private theorem exists_code_eq_closed {γ : OmegaOne} {F : Set Ambient}
    (hFc : IsClosed F) (hFsat : SatBelow γ F) :
    ∃ S : Set ℕ, closedFromCode γ S = F := by
  refine ⟨{n : ℕ | basisBelow γ n ⊆ Fᶜ}, ?_⟩
  ext x
  simp only [closedFromCode, mem_compl_iff, mem_iUnion, exists_prop, mem_ofPred_eq]
  constructor
  · intro h
    by_contra hxF
    obtain ⟨n, hxn, hnsub⟩ := exists_basisBelow_subset hFc.isOpen_compl (satBelow_compl hFsat) hxF
    exact h ⟨n, hnsub, hxn⟩
  · rintro hxF ⟨n, hnsub, hxn⟩
    exact hnsub hxn hxF

/-! ### Clopen probability contents and elementary Carathéodory outer measures -/

/-- A finitely additive probability content on the clopen algebra below `α`, supported on `Y`. -/
private structure IsContentBelow (α : OmegaOne) (Y : Set Ambient) (ν : Set Ambient → ℝ) : Prop where
  nonneg : ∀ C, IsClopenBelow α C → 0 ≤ ν C
  empty : ν ∅ = 0
  univ : ν Set.univ = 1
  add_disjoint : ∀ C₁ C₂, IsClopenBelow α C₁ → IsClopenBelow α C₂ → Disjoint C₁ C₂ →
    ν (C₁ ∪ C₂) = ν C₁ + ν C₂
  support : ∀ C, IsClopenBelow α C → (0 < ν C ↔ (C ∩ Y).Nonempty)

private theorem IsContentBelow.mono {α : OmegaOne} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) {C₁ C₂ : Set Ambient}
    (hC₁ : IsClopenBelow α C₁) (hC₂ : IsClopenBelow α C₂) (hsub : C₁ ⊆ C₂) :
    ν C₁ ≤ ν C₂ := by
  have hEq : C₁ ∪ (C₂ \ C₁) = C₂ := union_sdiff_cancel hsub
  rw [← hEq, hν.add_disjoint C₁ (C₂ \ C₁) hC₁ (isClopenBelow_sdiff hC₂ hC₁)
    disjoint_sdiff_self_right]
  linarith [hν.nonneg (C₂ \ C₁) (isClopenBelow_sdiff hC₂ hC₁)]

private theorem IsContentBelow.le_one {α : OmegaOne} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) {C : Set Ambient} (hC : IsClopenBelow α C) : ν C ≤ 1 :=
  (hν.mono hC (isClopenBelow_univ α) (subset_univ C)).trans_eq hν.univ

private theorem IsContentBelow.union_le {α : OmegaOne} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) {C₁ C₂ : Set Ambient}
    (hC₁ : IsClopenBelow α C₁) (hC₂ : IsClopenBelow α C₂) :
    ν (C₁ ∪ C₂) ≤ ν C₁ + ν C₂ := by
  have hEq : C₁ ∪ C₂ = C₁ ∪ (C₂ \ C₁) := by ext x; by_cases hx : x ∈ C₁ <;> simp [hx]
  rw [hEq, hν.add_disjoint C₁ (C₂ \ C₁) hC₁ (isClopenBelow_sdiff hC₂ hC₁)
    disjoint_sdiff_self_right]
  linarith [hν.mono (isClopenBelow_sdiff hC₂ hC₁) hC₂ sdiff_subset]

private theorem IsContentBelow.biUnion_finset_le {α : OmegaOne} {Y : Set Ambient}
    {ν : Set Ambient → ℝ} (hν : IsContentBelow α Y ν) {ι : Type*} (F : Finset ι)
    {C : ι → Set Ambient} (hC : ∀ i ∈ F, IsClopenBelow α (C i)) :
    ν (⋃ i ∈ F, C i) ≤ ∑ i ∈ F, ν (C i) := by
  classical
  induction F using Finset.induction_on with
  | empty => simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, hν.empty,
      Finset.sum_empty, Std.le_refl]
  | insert a s has ih =>
    rw [Finset.set_biUnion_insert, Finset.sum_insert has]
    have h1 := hν.union_le (hC a (Finset.mem_insert_self a s))
      (isClopenBelow_biUnion_finset s fun i hi ↦ hC i (Finset.mem_insert_of_mem hi))
    have h2 := ih fun i hi ↦ hC i (Finset.mem_insert_of_mem hi)
    linarith

private theorem IsContentBelow.biUnion_finset_eq {α : OmegaOne} {Y : Set Ambient}
    {ν : Set Ambient → ℝ} (hν : IsContentBelow α Y ν) {ι : Type*} (F : Finset ι)
    {C : ι → Set Ambient} (hC : ∀ i ∈ F, IsClopenBelow α (C i))
    (hdisj : (F : Set ι).PairwiseDisjoint C) :
    ν (⋃ i ∈ F, C i) = ∑ i ∈ F, ν (C i) := by
  classical
  induction F using Finset.induction_on with
  | empty => simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, hν.empty,
      Finset.sum_empty]
  | insert a s has ih =>
    rw [Finset.set_biUnion_insert, Finset.sum_insert has]
    have hdisj_a : Disjoint (C a) (⋃ i ∈ s, C i) := by
      rw [disjoint_iUnion₂_right]
      intro i his
      exact hdisj (Finset.mem_coe.2 (Finset.mem_insert_self a s))
        (Finset.mem_coe.2 (Finset.mem_insert_of_mem his)) (fun h ↦ has (h ▸ his))
    rw [hν.add_disjoint (C a) (⋃ i ∈ s, C i) (hC a (Finset.mem_insert_self a s))
      (isClopenBelow_biUnion_finset s fun i hi ↦ hC i (Finset.mem_insert_of_mem hi)) hdisj_a,
      ih (fun i hi ↦ hC i (Finset.mem_insert_of_mem hi))
        (hdisj.subset (by intro i hi; exact Finset.mem_coe.2 (Finset.mem_insert_of_mem hi)))]

/-- Elementary Carathéodory outer measure generated by a clopen content `ν` below `α`. -/
private def outerMeasure (α : OmegaOne) (ν : Set Ambient → ℝ) (S : Set Ambient) : ℝ :=
  sInf {r : ℝ | ∃ C : ℕ → Set Ambient,
    (∀ n, IsClopenBelow α (C n)) ∧ S ⊆ ⋃ n, C n ∧ Summable (fun n ↦ ν (C n)) ∧
    r = ∑' n, ν (C n)}

private theorem outerMeasure_bddBelow {α : OmegaOne} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) (S : Set Ambient) :
    BddBelow {r : ℝ | ∃ C : ℕ → Set Ambient,
      (∀ n, IsClopenBelow α (C n)) ∧ S ⊆ ⋃ n, C n ∧ Summable (fun n ↦ ν (C n)) ∧
      r = ∑' n, ν (C n)} := by
  refine ⟨0, ?_⟩
  rintro r ⟨C, hC, _, _, rfl⟩
  exact tsum_nonneg fun n ↦ hν.nonneg (C n) (hC n)

private theorem outerMeasure_nonempty {α : OmegaOne} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) (S : Set Ambient) :
    {r : ℝ | ∃ C : ℕ → Set Ambient,
      (∀ n, IsClopenBelow α (C n)) ∧ S ⊆ ⋃ n, C n ∧ Summable (fun n ↦ ν (C n)) ∧
      r = ∑' n, ν (C n)}.Nonempty := by
  let C : ℕ → Set Ambient := fun n ↦ if n = 0 then Set.univ else ∅
  have hC : ∀ n, IsClopenBelow α (C n) := fun n ↦ by
    dsimp only [C]; split_ifs
    · exact isClopenBelow_univ α
    · exact isClopenBelow_empty α
  have hcov : S ⊆ ⋃ n, C n := fun x _ ↦ mem_iUnion.2 ⟨0, by simp only [↓reduceIte, mem_univ, C]⟩
  have hsum : Summable (fun n ↦ ν (C n)) := by
    refine summable_of_ne_finset_zero (s := {0}) fun n hn ↦ ?_
    simp only [Finset.mem_singleton] at hn
    simp only [hn, ↓reduceIte, hν.empty, C]
  exact ⟨∑' n, ν (C n), C, hC, hcov, hsum, rfl⟩

private theorem outerMeasure_nonneg {α : OmegaOne} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) (S : Set Ambient) : 0 ≤ outerMeasure α ν S :=
  le_csInf (outerMeasure_nonempty hν S) fun _ ⟨C, hC, _, _, hr⟩ ↦
    hr ▸ tsum_nonneg fun n ↦ hν.nonneg (C n) (hC n)

private theorem outerMeasure_le_tsum {α : OmegaOne} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) {S : Set Ambient} {C : ℕ → Set Ambient}
    (hC : ∀ n, IsClopenBelow α (C n)) (hcov : S ⊆ ⋃ n, C n) (hsum : Summable (fun n ↦ ν (C n))) :
    outerMeasure α ν S ≤ ∑' n, ν (C n) :=
  csInf_le (outerMeasure_bddBelow hν S) ⟨C, hC, hcov, hsum, rfl⟩

private theorem outerMeasure_mono {α : OmegaOne} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) {S T : Set Ambient} (hST : S ⊆ T) :
    outerMeasure α ν S ≤ outerMeasure α ν T :=
  le_csInf (outerMeasure_nonempty hν T) fun _ ⟨_, hC, hcov, hsum, hr⟩ ↦
    hr ▸ outerMeasure_le_tsum hν hC (hST.trans hcov) hsum

private theorem outerMeasure_clopen {α : OmegaOne} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) {C : Set Ambient} (hC : IsClopenBelow α C) :
    outerMeasure α ν C = ν C := by
  apply le_antisymm
  · let D : ℕ → Set Ambient := fun n ↦ if n = 0 then C else ∅
    have hD : ∀ n, IsClopenBelow α (D n) := fun n ↦ by
      dsimp only [D]; split_ifs
      · exact hC
      · exact isClopenBelow_empty α
    have hcov : C ⊆ ⋃ n, D n := fun x hx ↦ mem_iUnion.2 ⟨0, by simpa only [↓reduceIte, D] using hx⟩
    have hsum : Summable (fun n ↦ ν (D n)) := by
      refine summable_of_ne_finset_zero (s := {0}) fun n hn ↦ ?_
      simp only [Finset.mem_singleton] at hn
      simp only [hn, ↓reduceIte, hν.empty, D]
    have hval : ∑' n, ν (D n) = ν C := by
      rw [tsum_eq_single 0]
      · simp only [↓reduceIte, D]
      · intro n hn; simp only [hn, ↓reduceIte, hν.empty, D]
    exact (outerMeasure_le_tsum hν hD hcov hsum).trans_eq hval
  · refine le_csInf (outerMeasure_nonempty hν C) ?_
    rintro _ ⟨D, hD, hcov, hsum, rfl⟩
    obtain ⟨F, hF⟩ := hC.1.isClosed.isCompact.elim_finite_subcover D (fun n ↦ (hD n).1.isOpen) hcov
    calc ν C ≤ ν (⋃ n ∈ F, D n) :=
          hν.mono hC (isClopenBelow_biUnion_finset F fun n _ ↦ hD n) hF
      _ ≤ ∑ n ∈ F, ν (D n) := hν.biUnion_finset_le F fun n _ ↦ hD n
      _ ≤ ∑' n, ν (D n) := hsum.sum_le_tsum F fun n _ ↦ hν.nonneg (D n) (hD n)

private theorem outerMeasure_empty {α : OmegaOne} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) : outerMeasure α ν ∅ = 0 := by
  rw [outerMeasure_clopen hν (isClopenBelow_empty α), hν.empty]

private theorem exists_cover_lt {α : OmegaOne} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) (S : Set Ambient) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : ℕ → Set Ambient,
      (∀ n, IsClopenBelow α (C n)) ∧ S ⊆ ⋃ n, C n ∧ Summable (fun n ↦ ν (C n)) ∧
      ∑' n, ν (C n) < outerMeasure α ν S + ε := by
  obtain ⟨r, ⟨C, hC, hcov, hsum, rfl⟩, hlt⟩ :=
    exists_lt_of_csInf_lt (outerMeasure_nonempty hν S) (lt_add_of_pos_right _ hε)
  exact ⟨C, hC, hcov, hsum, hlt⟩

/-- Countable subadditivity of `outerMeasure`. -/
private theorem outerMeasure_iUnion_le {α : OmegaOne} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) (S : ℕ → Set Ambient)
    (hS : Summable (fun k ↦ outerMeasure α ν (S k))) :
    outerMeasure α ν (⋃ k, S k) ≤ ∑' k, outerMeasure α ν (S k) := by
  classical
  refine le_of_forall_pos_le_add fun ε hε ↦ ?_
  have hcov_k : ∀ k : ℕ, ∃ C : ℕ → Set Ambient,
      (∀ n, IsClopenBelow α (C n)) ∧ S k ⊆ ⋃ n, C n ∧ Summable (fun n ↦ ν (C n)) ∧
      ∑' n, ν (C n) < outerMeasure α ν (S k) + ε * (1 / 2 : ℝ) ^ (k + 1) := fun k ↦
    exists_cover_lt hν (S k) (by positivity)
  choose C hC hCcov hCsum hClt using hcov_k
  let g : ℕ × ℕ → ℝ := fun p ↦ ν (C p.1 p.2)
  have hg_nonneg : ∀ p, 0 ≤ g p := fun p ↦ hν.nonneg _ (hC p.1 p.2)
  have hgeo_sum : Summable (fun k : ℕ ↦ ε * (1 / 2 : ℝ) ^ (k + 1)) :=
    (summable_geometric_two.comp_injective (fun _ _ h ↦ by omega)).mul_left ε
  have hgeo_val : ∑' k : ℕ, ε * (1 / 2 : ℝ) ^ (k + 1) = ε := by
    have h1 : (fun k : ℕ ↦ ε * (1 / 2 : ℝ) ^ (k + 1)) =
        fun k ↦ (ε * (1 / 2 : ℝ)) * (1 / 2 : ℝ) ^ k := by
      ext k; ring
    rw [h1, tsum_mul_left, tsum_geometric_two]
    ring
  have hg_fin : ∀ F : Finset (ℕ × ℕ), ∑ p ∈ F, g p ≤ (∑' k, outerMeasure α ν (S k)) + ε := by
    intro F
    let K : ℕ := F.sup Prod.fst + 1
    let N : ℕ := F.sup Prod.snd + 1
    have hFsub : F ⊆ Finset.range K ×ˢ Finset.range N := fun p hp ↦
      Finset.mem_product.2
        ⟨Finset.mem_range.2 (Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hp)),
         Finset.mem_range.2 (Nat.lt_succ_of_le (Finset.le_sup (f := Prod.snd) hp))⟩
    calc ∑ p ∈ F, g p
        ≤ ∑ p ∈ Finset.range K ×ˢ Finset.range N, g p :=
          Finset.sum_le_sum_of_subset_of_nonneg hFsub fun p _ _ ↦ hg_nonneg p
      _ = ∑ k ∈ Finset.range K, ∑ n ∈ Finset.range N, ν (C k n) := Finset.sum_product _ _ _
      _ ≤ ∑ k ∈ Finset.range K, ∑' n, ν (C k n) :=
          Finset.sum_le_sum fun k _ ↦
            (hCsum k).sum_le_tsum (Finset.range N) fun n _ ↦ hν.nonneg _ (hC k n)
      _ ≤ ∑ k ∈ Finset.range K, (outerMeasure α ν (S k) + ε * (1 / 2 : ℝ) ^ (k + 1)) :=
          Finset.sum_le_sum fun k _ ↦ (hClt k).le
      _ ≤ ∑' k, (outerMeasure α ν (S k) + ε * (1 / 2 : ℝ) ^ (k + 1)) :=
          (hS.add hgeo_sum).sum_le_tsum (Finset.range K) fun k _ ↦
            add_nonneg (outerMeasure_nonneg hν (S k)) (by positivity)
      _ = (∑' k, outerMeasure α ν (S k)) + ε := by rw [hS.tsum_add hgeo_sum, hgeo_val]
  have hg_sum : Summable g := summable_of_sum_le hg_nonneg hg_fin
  have hg_tsum : ∑' p, g p ≤ (∑' k, outerMeasure α ν (S k)) + ε :=
    Real.tsum_le_of_sum_le hg_nonneg hg_fin
  let D : ℕ → Set Ambient := fun m ↦ C (Nat.pairEquiv.symm m).1 (Nat.pairEquiv.symm m).2
  have hD : ∀ m, IsClopenBelow α (D m) := fun m ↦ hC _ _
  have hDcov : (⋃ k, S k) ⊆ ⋃ m, D m := by
    intro x hx
    rcases mem_iUnion.1 hx with ⟨k, hxk⟩
    rcases mem_iUnion.1 (hCcov k hxk) with ⟨n, hxn⟩
    refine mem_iUnion.2 ⟨Nat.pairEquiv (k, n), ?_⟩
    simpa only [D, Equiv.symm_apply_apply] using hxn
  have hDsum : Summable (fun m ↦ ν (D m)) :=
    (Nat.pairEquiv.symm.summable_iff (f := g)).2 hg_sum
  have hDval : ∑' m, ν (D m) = ∑' p, g p :=
    Equiv.tsum_eq Nat.pairEquiv.symm g
  exact (outerMeasure_le_tsum hν hD hDcov hDsum).trans (hDval ▸ hg_tsum)

private theorem outerMeasure_union_le {α : OmegaOne} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) (S T : Set Ambient) :
    outerMeasure α ν (S ∪ T) ≤ outerMeasure α ν S + outerMeasure α ν T := by
  let U : ℕ → Set Ambient := fun k ↦ match k with | 0 => S | 1 => T | _ + 2 => ∅
  have hEq : S ∪ T = ⋃ k, U k := by
    ext x
    simp only [mem_union, mem_iUnion]
    constructor
    · rintro (h | h)
      · exact ⟨0, h⟩
      · exact ⟨1, h⟩
    · rintro ⟨_ | _ | k, h⟩
      · exact Or.inl h
      · exact Or.inr h
      · exact False.elim h
  have hsum : Summable (fun k ↦ outerMeasure α ν (U k)) := by
    refine summable_of_ne_finset_zero (s := {0, 1}) fun k hk ↦ ?_
    match k with
    | 0 => simp only [Finset.mem_insert, Finset.mem_singleton, zero_ne_one, or_false,
        not_true_eq_false] at hk
    | 1 => simp only [Finset.mem_insert, one_ne_zero, Finset.mem_singleton, or_true,
        not_true_eq_false] at hk
    | _ + 2 => exact outerMeasure_empty hν
  have hval : ∑' k, outerMeasure α ν (U k) = outerMeasure α ν S + outerMeasure α ν T := by
    rw [tsum_eq_sum (s := {0, 1})]
    · simp only [Finset.mem_singleton, zero_ne_one, not_false_eq_true, Finset.sum_insert,
        Finset.sum_singleton, U]
    · intro k hk
      match k with
      | 0 => simp only [Finset.mem_insert, Finset.mem_singleton, zero_ne_one, or_false,
          not_true_eq_false] at hk
      | 1 => simp only [Finset.mem_insert, one_ne_zero, Finset.mem_singleton, or_true,
          not_true_eq_false] at hk
      | _ + 2 => exact outerMeasure_empty hν
  rw [hEq, ← hval]
  exact outerMeasure_iUnion_le hν U hsum

private theorem outerMeasure_iUnion_eq_zero {α : OmegaOne} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) {ι : Type*} [Countable ι] {S : ι → Set Ambient}
    (hS : ∀ i, outerMeasure α ν (S i) = 0) :
    outerMeasure α ν (⋃ i, S i) = 0 := by
  by_cases hne : Nonempty ι
  · obtain ⟨e, he⟩ := exists_surjective_nat ι
    have hsub : (⋃ i, S i) ⊆ ⋃ n : ℕ, S (e n) := by
      intro x hx
      rcases mem_iUnion.1 hx with ⟨i, hxi⟩
      obtain ⟨n, rfl⟩ := he i
      exact mem_iUnion.2 ⟨n, hxi⟩
    apply le_antisymm _ (outerMeasure_nonneg hν _)
    have hsum : Summable (fun n : ℕ ↦ outerMeasure α ν (S (e n))) := by
      simp only [hS, summable_zero]
    calc outerMeasure α ν (⋃ i, S i)
        ≤ outerMeasure α ν (⋃ n : ℕ, S (e n)) := outerMeasure_mono hν hsub
      _ ≤ ∑' n : ℕ, outerMeasure α ν (S (e n)) := outerMeasure_iUnion_le hν _ hsum
      _ = 0 := by simp only [hS, tsum_zero]
  · have : IsEmpty ι := not_nonempty_iff.1 hne
    simp only [iUnion_of_empty, outerMeasure_empty hν]

/-- Every clopen set below `α` is Carathéodory-measurable for `outerMeasure α ν`. -/
private theorem outerMeasure_caratheodory_clopen {α : OmegaOne} {Y : Set Ambient}
    {ν : Set Ambient → ℝ} (hν : IsContentBelow α Y ν) (S : Set Ambient)
    {A : Set Ambient} (hA : IsClopenBelow α A) :
    outerMeasure α ν S = outerMeasure α ν (S ∩ A) + outerMeasure α ν (S \ A) := by
  apply le_antisymm
  · have hEq : S = (S ∩ A) ∪ (S \ A) := (inter_union_sdiff S A).symm
    conv_lhs => rw [hEq]
    exact outerMeasure_union_le hν (S ∩ A) (S \ A)
  · refine le_csInf (outerMeasure_nonempty hν S) ?_
    rintro _ ⟨C, hC, hcov, hsum, rfl⟩
    have h1 : ∀ n, IsClopenBelow α (C n ∩ A) := fun n ↦ isClopenBelow_inter (hC n) hA
    have h2 : ∀ n, IsClopenBelow α (C n \ A) := fun n ↦ isClopenBelow_sdiff (hC n) hA
    have hadd : ∀ n, ν (C n) = ν (C n ∩ A) + ν (C n \ A) := fun n ↦ by
      have hEq : (C n ∩ A) ∪ (C n \ A) = C n := inter_union_sdiff (C n) A
      rw [← hν.add_disjoint _ _ (h1 n) (h2 n)
        (disjoint_sdiff_self_right.mono_left inter_subset_right), hEq]
    have hsum1 : Summable (fun n ↦ ν (C n ∩ A)) :=
      Summable.of_nonneg_of_le (fun n ↦ hν.nonneg _ (h1 n))
        (fun n ↦ hν.mono (h1 n) (hC n) inter_subset_left) hsum
    have hsum2 : Summable (fun n ↦ ν (C n \ A)) :=
      Summable.of_nonneg_of_le (fun n ↦ hν.nonneg _ (h2 n))
        (fun n ↦ hν.mono (h2 n) (hC n) sdiff_subset) hsum
    have hcov1 : S ∩ A ⊆ ⋃ n, (C n ∩ A) := by
      rintro x ⟨hxS, hxA⟩
      rcases mem_iUnion.1 (hcov hxS) with ⟨n, hxn⟩
      exact mem_iUnion.2 ⟨n, hxn, hxA⟩
    have hcov2 : S \ A ⊆ ⋃ n, (C n \ A) := by
      rintro x ⟨hxS, hxA⟩
      rcases mem_iUnion.1 (hcov hxS) with ⟨n, hxn⟩
      exact mem_iUnion.2 ⟨n, hxn, hxA⟩
    calc outerMeasure α ν (S ∩ A) + outerMeasure α ν (S \ A)
        ≤ (∑' n, ν (C n ∩ A)) + (∑' n, ν (C n \ A)) :=
          add_le_add (outerMeasure_le_tsum hν h1 hcov1 hsum1)
            (outerMeasure_le_tsum hν h2 hcov2 hsum2)
      _ = ∑' n, (ν (C n ∩ A) + ν (C n \ A)) := (hsum1.tsum_add hsum2).symm
      _ = ∑' n, ν (C n) := tsum_congr fun n ↦ (hadd n).symm

/-- Disjoint clopen sets below `α` add on intersections with any subset `S`. -/
private theorem outerMeasure_inter_union_clopen {α : OmegaOne} {Y : Set Ambient}
    {ν : Set Ambient → ℝ} (hν : IsContentBelow α Y ν) (S : Set Ambient)
    {A B : Set Ambient} (hA : IsClopenBelow α A) (hAB : Disjoint A B) :
    outerMeasure α ν ((A ∪ B) ∩ S) = outerMeasure α ν (A ∩ S) + outerMeasure α ν (B ∩ S) := by
  have h1 : ((A ∪ B) ∩ S) ∩ A = A ∩ S := by
    ext x; simp only [mem_inter_iff, mem_union]; tauto
  have h2 : ((A ∪ B) ∩ S) \ A = B ∩ S := by
    ext x
    simp only [Set.mem_sdiff, mem_inter_iff]
    constructor
    · rintro ⟨⟨hxA | hxB, hxS⟩, hnotA⟩
      · exact False.elim (hnotA hxA)
      · exact ⟨hxB, hxS⟩
    · rintro ⟨hxB, hxS⟩
      exact ⟨⟨Or.inr hxB, hxS⟩, fun hxA ↦ disjoint_left.1 hAB hxA hxB⟩
  rw [outerMeasure_caratheodory_clopen hν ((A ∪ B) ∩ S) hA, h1, h2]

/-- Additivity on the splitting of a clopen set below `α` by a closed set saturated below `α`. -/
private theorem outerMeasure_sdiff_add_inter_closed {α : OmegaOne} {Y : Set Ambient}
    {ν : Set Ambient → ℝ} (hν : IsContentBelow α Y ν) {A K : Set Ambient}
    (hA : IsClopenBelow α A) (hKc : IsClosed K) (hKsat : SatBelow α K) :
    outerMeasure α ν (A \ K) + outerMeasure α ν (A ∩ K) = ν A := by
  classical
  apply le_antisymm
  · let B : ℕ → Set Ambient := fun n ↦ if basisBelow α n ⊆ A \ K then basisBelow α n else ∅
    have hB : ∀ n, IsClopenBelow α (B n) := fun n ↦ by
      dsimp only [B]; split_ifs
      · exact isClopenBelow_basisBelow α n
      · exact isClopenBelow_empty α
    have hBsub : ∀ n, B n ⊆ A \ K := fun n ↦ by
      dsimp only [B]; split_ifs with h
      · exact h
      · exact empty_subset _
    have hBcov : A \ K = ⋃ n, B n := by
      ext x
      constructor
      · intro hx
        obtain ⟨n, hxn, hnsub⟩ := exists_basisBelow_subset
          (hA.1.isOpen.sdiff hKc) (satBelow_sdiff hA.2 hKsat) hx
        exact mem_iUnion.2 ⟨n, by simp only [hnsub, ↓reduceIte, hxn, B]⟩
      · intro hx
        rcases mem_iUnion.1 hx with ⟨n, hxn⟩
        exact hBsub n hxn
    let D : ℕ → Set Ambient := fun n ↦ B n \ ⋃ k ∈ Finset.range n, B k
    have hD : ∀ n, IsClopenBelow α (D n) := fun n ↦
      isClopenBelow_sdiff (hB n) (isClopenBelow_biUnion_finset (Finset.range n) fun k _ ↦ hB k)
    have hDsub : ∀ n, D n ⊆ A \ K := fun n ↦ sdiff_subset.trans (hBsub n)
    have hDdisj : Pairwise (Disjoint on D) := by
      intro m n hmn
      wlog hlt : m < n generalizing m n
      · exact (this hmn.symm (lt_of_le_of_ne (not_lt.1 hlt) hmn.symm)).symm
      change Disjoint (D m) (D n)
      rw [disjoint_left]
      intro x hxm hxn
      exact hxn.2 (mem_iUnion₂.2 ⟨m, Finset.mem_range.2 hlt, hxm.1⟩)
    have hDcov : A \ K ⊆ ⋃ n, D n := by
      intro x hx
      rw [hBcov] at hx
      have hex : ∃ n, x ∈ B n := mem_iUnion.1 hx
      let n := Nat.find hex
      refine mem_iUnion.2 ⟨n, Nat.find_spec hex, ?_⟩
      intro hmem
      rcases mem_iUnion₂.1 hmem with ⟨k, hk, hxk⟩
      exact Nat.find_min hex (Finset.mem_range.1 hk) hxk
    have hbound : ∀ N : ℕ, ∑ n ∈ Finset.range N, ν (D n) ≤ ν A - outerMeasure α ν (A ∩ K) := by
      intro N
      let E : Set Ambient := ⋃ n ∈ Finset.range N, D n
      have hE : IsClopenBelow α E := isClopenBelow_biUnion_finset (Finset.range N) fun n _ ↦ hD n
      have hEsub : E ⊆ A \ K := iUnion₂_subset fun n _ ↦ hDsub n
      have hEA : A ∩ E = E := inter_eq_right.2 (hEsub.trans sdiff_subset)
      have hAK : A ∩ K ⊆ A \ E := fun x ⟨hxA, hxK⟩ ↦ ⟨hxA, fun hxE ↦ (hEsub hxE).2 hxK⟩
      have hsumE : ν E = ∑ n ∈ Finset.range N, ν (D n) :=
        hν.biUnion_finset_eq (Finset.range N) (fun n _ ↦ hD n) (hDdisj.set_pairwise _)
      have hcar := outerMeasure_caratheodory_clopen hν A hE
      rw [outerMeasure_clopen hν hA, hEA, outerMeasure_clopen hν hE, hsumE] at hcar
      have hle := outerMeasure_mono hν hAK
      linarith
    have hDsum : Summable (fun n ↦ ν (D n)) :=
      summable_of_sum_range_le (fun n ↦ hν.nonneg _ (hD n)) hbound
    have hDtsum : ∑' n, ν (D n) ≤ ν A - outerMeasure α ν (A ∩ K) :=
      Real.tsum_le_of_sum_range_le (fun n ↦ hν.nonneg _ (hD n)) hbound
    have hle := outerMeasure_le_tsum hν hD hDcov hDsum
    linarith
  · rw [← outerMeasure_clopen hν hA]
    have hsub : A ⊆ (A \ K) ∪ (A ∩ K) := fun x hx ↦ by
      by_cases hxK : x ∈ K
      · exact Or.inr ⟨hx, hxK⟩
      · exact Or.inl ⟨hx, hxK⟩
    exact (outerMeasure_mono hν hsub).trans (outerMeasure_union_le hν _ _)

/-- If `ν_α` extends `ν_β` on `IsClopenBelow β`, then `outerMeasure α ν_α S ≤ outerMeasure β ν_β S`.
-/
private theorem outerMeasure_le_of_extends {β α : OmegaOne} (hβα : β ≤ α)
    {Yβ Yα : Set Ambient} {νβ να : Set Ambient → ℝ}
    (hνβ : IsContentBelow β Yβ νβ) (hνα : IsContentBelow α Yα να)
    (hext : ∀ C, IsClopenBelow β C → να C = νβ C) (S : Set Ambient) :
    outerMeasure α να S ≤ outerMeasure β νβ S := by
  refine le_csInf (outerMeasure_nonempty hνβ S) ?_
  rintro _ ⟨C, hC, hcov, hsum, rfl⟩
  have hCα : ∀ n, IsClopenBelow α (C n) := fun n ↦ isClopenBelow_mono hβα (hC n)
  have hEq : (fun n ↦ να (C n)) = fun n ↦ νβ (C n) := funext fun n ↦ hext (C n) (hC n)
  rw [← hEq] at hsum ⊢
  exact outerMeasure_le_tsum hνα hCα hcov hsum

/-- Key support-subset selection lemma at stage `α`: inside any closed `SatBelow α` set `F` of
positive outer measure, avoiding any outer-measure-zero set `N`, there is a closed `SatBelow α`
subset `C ⊆ (Y ∩ F) \ N` of positive outer measure such that every clopen-below-`α` set meeting `C`
meets `C` in positive outer measure. -/
private theorem exists_support_subset {α : OmegaOne} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hYc : IsClosed Y) (hYsat : SatBelow α Y) (hν : IsContentBelow α Y ν)
    {F N : Set Ambient} (hFc : IsClosed F) (hFsat : SatBelow α F)
    (hFpos : 0 < outerMeasure α ν F) (hNzero : outerMeasure α ν N = 0) :
    ∃ C : Set Ambient,
      IsClosed C ∧ SatBelow α C ∧ C ⊆ (Y ∩ F) \ N ∧ 0 < outerMeasure α ν C ∧
      ∀ B, IsClopenBelow α B → (B ∩ C).Nonempty → 0 < outerMeasure α ν (B ∩ C) := by
  classical
  -- Step 1: `outerMeasure α ν Yᶜ = 0`.
  have hYc_zero : outerMeasure α ν Yᶜ = 0 := by
    let idx : Set ℕ := {n : ℕ | basisBelow α n ⊆ Yᶜ}
    have hcov : Yᶜ ⊆ ⋃ n : idx, basisBelow α n.val := by
      intro x hx
      obtain ⟨n, hxn, hnsub⟩ := exists_basisBelow_subset hYc.isOpen_compl (satBelow_compl hYsat) hx
      exact mem_iUnion.2 ⟨⟨n, hnsub⟩, hxn⟩
    have hzero : ∀ n : idx, outerMeasure α ν (basisBelow α n.val) = 0 := by
      intro n
      rw [outerMeasure_clopen hν (isClopenBelow_basisBelow α n.val)]
      apply le_antisymm _ (hν.nonneg _ (isClopenBelow_basisBelow α n.val))
      by_contra hlt
      push Not at hlt
      obtain ⟨x, hxb, hxY⟩ := (hν.support _ (isClopenBelow_basisBelow α n.val)).1 hlt
      exact n.property hxb hxY
    apply le_antisymm _ (outerMeasure_nonneg hν Yᶜ)
    exact (outerMeasure_mono hν hcov).trans_eq (outerMeasure_iUnion_eq_zero hν hzero)
  -- Step 2: `outerMeasure α ν (Y ∩ F) = outerMeasure α ν F > 0`.
  have hYFpos : 0 < outerMeasure α ν (Y ∩ F) := by
    have hsub : F ⊆ (Y ∩ F) ∪ Yᶜ := fun x hxF ↦ by
      by_cases hxY : x ∈ Y
      · exact Or.inl ⟨hxY, hxF⟩
      · exact Or.inr hxY
    have hle := (outerMeasure_mono hν hsub).trans (outerMeasure_union_le hν (Y ∩ F) Yᶜ)
    linarith
  -- Step 3: Cover `N` by an open `SatBelow α` set `U` of outer measure `< μ*(Y ∩ F) / 2`.
  obtain ⟨D, hD, hNcov, hDsum, hDlt⟩ := exists_cover_lt hν N (half_pos hYFpos)
  rw [hNzero, zero_add] at hDlt
  let U : Set Ambient := ⋃ n, D n
  have hUo : IsOpen U := isOpen_iUnion fun n ↦ (hD n).1.isOpen
  have hUsat : SatBelow α U := satBelow_iUnion fun n ↦ (hD n).2
  have hUle : outerMeasure α ν U ≤ ∑' n, ν (D n) := outerMeasure_le_tsum hν hD Subset.rfl hDsum
  -- Step 4: `K := (Y ∩ F) \ U` is closed, `SatBelow α`, disjoint from `N`, of positive measure.
  let K : Set Ambient := (Y ∩ F) \ U
  have hKc : IsClosed K := (hYc.inter hFc).sdiff hUo
  have hKsat : SatBelow α K := satBelow_sdiff (satBelow_inter hYsat hFsat) hUsat
  have hKsub : K ⊆ (Y ∩ F) \ N := fun x ⟨hxYF, hxU⟩ ↦ ⟨hxYF, fun hxN ↦ hxU (hNcov hxN)⟩
  have hKpos : 0 < outerMeasure α ν K := by
    have hsub : Y ∩ F ⊆ K ∪ U := fun x hx ↦ by
      by_cases hxU : x ∈ U
      · exact Or.inr hxU
      · exact Or.inl ⟨hx, hxU⟩
    have hle := (outerMeasure_mono hν hsub).trans (outerMeasure_union_le hν K U)
    linarith
  -- Step 5: Remove all basic clopen sets meeting `K` in outer measure `0`.
  let NullIdx : Set ℕ := {n : ℕ | outerMeasure α ν (K ∩ basisBelow α n) = 0}
  let Z : Set Ambient := ⋃ n ∈ NullIdx, basisBelow α n
  have hZo : IsOpen Z := isOpen_biUnion fun n _ ↦ (isClopenBelow_basisBelow α n).1.isOpen
  have hZsat : SatBelow α Z :=
    satBelow_iUnion fun n ↦ satBelow_iUnion fun _ ↦ (isClopenBelow_basisBelow α n).2
  let C : Set Ambient := K \ Z
  have hCc : IsClosed C := hKc.sdiff hZo
  have hCsat : SatBelow α C := satBelow_sdiff hKsat hZsat
  have hCsub : C ⊆ (Y ∩ F) \ N := sdiff_subset.trans hKsub
  have hKdiff_zero : outerMeasure α ν (K \ C) = 0 := by
    have hsub : K \ C ⊆ ⋃ n : NullIdx, (K ∩ basisBelow α n.val) := by
      rintro x ⟨hxK, hxC⟩
      have hxZ : x ∈ Z := by
        by_contra hnot
        exact hxC ⟨hxK, hnot⟩
      rcases mem_iUnion₂.1 hxZ with ⟨n, hn, hxn⟩
      exact mem_iUnion.2 ⟨⟨n, hn⟩, hxK, hxn⟩
    apply le_antisymm _ (outerMeasure_nonneg hν _)
    exact (outerMeasure_mono hν hsub).trans_eq
      (outerMeasure_iUnion_eq_zero hν fun n : NullIdx ↦ n.property)
  have hCpos : 0 < outerMeasure α ν C := by
    have hsub : K ⊆ C ∪ (K \ C) := fun x hxK ↦ by
      by_cases hxC : x ∈ C
      · exact Or.inl hxC
      · exact Or.inr ⟨hxK, hxC⟩
    have hle := (outerMeasure_mono hν hsub).trans (outerMeasure_union_le hν C (K \ C))
    linarith
  refine ⟨C, hCc, hCsat, hCsub, hCpos, fun B hB ⟨x, hxB, hxC⟩ ↦ ?_⟩
  obtain ⟨n, hxn, hnsub⟩ := exists_basisBelow_subset hB.1.isOpen hB.2 hxB
  have hnpos : 0 < outerMeasure α ν (K ∩ basisBelow α n) := by
    apply lt_of_le_of_ne (outerMeasure_nonneg hν _)
    intro heq
    exact hxC.2 (mem_iUnion₂.2 ⟨n, heq.symm, hxn⟩)
  have hsub : K ∩ basisBelow α n ⊆ (B ∩ C) ∪ (K \ C) := by
    rintro y ⟨hyK, hyn⟩
    by_cases hyC : y ∈ C
    · exact Or.inl ⟨hnsub hyn, hyC⟩
    · exact Or.inr ⟨hyK, hyC⟩
  have hle := (outerMeasure_mono hν hsub).trans (outerMeasure_union_le hν (B ∩ C) (K \ C))
  linarith

/-! ### Base stage (`⊥`): fair coin clopen content on `Cantor = ℕ → Bool` -/

/-- A subset of `Ambient` depends only on the first `N` coordinates of `Cantor`. -/
private def DependsOnFirst (N : ℕ) (C : Set Ambient) : Prop :=
  ∀ ⦃x y : Ambient⦄, (∀ i < N, x.1 i = y.1 i) → (x ∈ C ↔ y ∈ C)

private theorem exists_dependsOnFirst {C : Set Ambient} (hC : IsClopenBelow ⊥ C) :
    ∃ N : ℕ, DependsOnFirst N C := by
  classical
  have hcov : ∀ x : C, ∃ I : Finset ℕ,
      cyl (I.image fun n ↦ (n, x.val.1 n)) ∅ ⊆ C := fun x ↦ by
    obtain ⟨I, J, hsub⟩ := exists_cyl_below_subset hC.1.isOpen hC.2 x.property
    refine ⟨I, ?_⟩
    have hJe : J = ∅ := by
      ext ξ
      exact False.elim (not_lt_bot (mem_Iio.1 ξ.property))
    simpa only [ge_iff_le, hJe, Finset.image_empty] using hsub
  choose I hI using hcov
  let U : C → Set Ambient := fun x ↦ cyl ((I x).image fun n ↦ (n, x.val.1 n)) ∅
  have hUopen : ∀ x : C, IsOpen (U x) := fun x ↦ (isClopen_cyl _ _).isOpen
  have hCcov : C ⊆ ⋃ x : C, U x := fun x hx ↦
    mem_iUnion.2 ⟨⟨x, hx⟩, ⟨by intro p hp; rcases Finset.mem_image.1 hp with ⟨n, _, rfl⟩; rfl,
      fun _ h ↦ False.elim (Finset.notMem_empty _ h)⟩⟩
  obtain ⟨F, hF⟩ := hC.1.isClosed.isCompact.elim_finite_subcover U hUopen hCcov
  let N : ℕ := (F.biUnion I).sup id + 1
  refine ⟨N, fun x y hxy ↦ ?_⟩
  have hdir : ∀ {a b : Ambient}, (∀ i < N, a.1 i = b.1 i) → a ∈ C → b ∈ C := by
    intro a b hab haC
    obtain ⟨c, hcF, hac⟩ := mem_iUnion₂.1 (hF haC)
    refine hI c ⟨?_, fun _ h ↦ False.elim (Finset.notMem_empty _ h)⟩
    intro p hp
    rcases Finset.mem_image.1 hp with ⟨n, hnI, rfl⟩
    have hnN : n < N := Nat.lt_succ_of_le
      (Finset.le_sup (f := id) (Finset.mem_biUnion.2 ⟨c, hcF, hnI⟩))
    rw [← hab n hnN]
    exact hac.1 (n, c.val.1 n) (Finset.mem_image_of_mem _ hnI)
  exact ⟨hdir hxy, hdir fun i hi ↦ (hxy i hi).symm⟩

private def padFin (N : ℕ) (w : Fin N → Bool) : Ambient :=
  (fun i ↦ if h : i < N then w ⟨i, h⟩ else false, fun _ ↦ false)

private def coinCount (N : ℕ) (C : Set Ambient) : ℕ :=
  open Classical in
  (Finset.univ.filter fun w : Fin N → Bool ↦ padFin N w ∈ C).card

private def coinRatio (N : ℕ) (C : Set Ambient) : ℝ :=
  (coinCount N C : ℝ) / (2 : ℝ) ^ N

private theorem coinCount_succ {N : ℕ} {C : Set Ambient} (hN : DependsOnFirst N C) :
    coinCount (N + 1) C = 2 * coinCount N C := by
  classical
  let e : (Fin (N + 1) → Bool) ≃ (Fin N → Bool) × Bool :=
    { toFun := fun w ↦ (fun i ↦ w i.castSucc, w (Fin.last N))
      invFun := fun p i ↦ Fin.lastCases p.2 p.1 i
      left_inv := fun w ↦ by
        funext i
        refine Fin.lastCases ?_ (fun j ↦ ?_) i <;> simp
      right_inv := fun ⟨v, b⟩ ↦ by
        ext i <;> simp }
  have hmem : ∀ w : Fin (N + 1) → Bool, padFin (N + 1) w ∈ C ↔ padFin N (e w).1 ∈ C := by
    intro w
    apply hN
    intro i hi
    have hi' : i < N + 1 := Nat.lt_succ_of_lt hi
    simp only [padFin, dite_eq_left hi, dite_eq_left hi', e, Equiv.coe_fn_mk, Fin.castSucc_mk]
  let S₁ : Finset (Fin (N + 1) → Bool) := Finset.univ.filter fun w ↦ padFin (N + 1) w ∈ C
  let S₂ : Finset (Fin N → Bool) := Finset.univ.filter fun v ↦ padFin N v ∈ C
  have hcard : S₁.card = (S₂ ×ˢ (Finset.univ : Finset Bool)).card := by
    refine Finset.card_bij (fun w _ ↦ e w) ?_ ?_ ?_
    · intro w hw
      rw [Finset.mem_filter] at hw
      exact Finset.mem_product.2 ⟨Finset.mem_filter.2 ⟨Finset.mem_univ _, (hmem w).1 hw.2⟩,
        Finset.mem_univ _⟩
    · intro w₁ _ w₂ _ h
      exact e.injective h
    · intro p hp
      rcases Finset.mem_product.1 hp with ⟨hp1, _⟩
      rw [Finset.mem_filter] at hp1
      refine ⟨e.symm p, Finset.mem_filter.2 ⟨Finset.mem_univ _, ?_⟩, e.apply_symm_apply p⟩
      rw [hmem, e.apply_symm_apply]
      exact hp1.2
  have hS₁ : coinCount (N + 1) C = S₁.card := by
    unfold coinCount; convert rfl
  have hS₂ : coinCount N C = S₂.card := by
    unfold coinCount; convert rfl
  rw [hS₁, hS₂, hcard, Finset.card_product]
  simp only [Fintype.univ_bool, Finset.mem_singleton, Bool.true_eq_false, not_false_eq_true,
      Finset.card_insert_of_notMem, Finset.card_singleton, Nat.reduceAdd, mul_comm]

private theorem coinRatio_eq_of_le {N M : ℕ} {C : Set Ambient} (hN : DependsOnFirst N C)
    (hNM : N ≤ M) : coinRatio M C = coinRatio N C := by
  induction hNM with
  | refl => rfl
  | @step k hNk ih =>
    have hk : DependsOnFirst k C := fun x y hxy ↦ hN fun i hi ↦ hxy i (lt_of_lt_of_le hi hNk)
    have hsucc : coinRatio (k + 1) C = coinRatio k C := by
      dsimp only [coinRatio]
      rw [coinCount_succ hk, Nat.cast_mul, Nat.cast_ofNat, pow_succ']
      field_simp
    exact hsucc.trans ih

/-- Fair coin clopen content at stage `⊥`. -/
private def fairCoinContent (C : Set Ambient) : ℝ :=
  open Classical in
  if h : ∃ N : ℕ, DependsOnFirst N C then coinRatio h.choose C else 0

private theorem fairCoinContent_eq {N : ℕ} {C : Set Ambient} (hN : DependsOnFirst N C) :
    fairCoinContent C = coinRatio N C := by
  classical
  have hex : ∃ M : ℕ, DependsOnFirst M C := ⟨N, hN⟩
  dsimp only [fairCoinContent]
  rw [dite_eq_left_of_eq_true (eq_true hex)]
  have h1 := coinRatio_eq_of_le hex.choose_spec (le_max_left hex.choose N)
  have h2 := coinRatio_eq_of_le hN (le_max_right hex.choose N)
  exact h1.symm.trans h2

private theorem isContentBelow_fairCoinContent :
    IsContentBelow ⊥ Set.univ fairCoinContent where
  nonneg C hC := by
    obtain ⟨N, hN⟩ := exists_dependsOnFirst hC
    rw [fairCoinContent_eq hN]
    dsimp only [coinRatio]
    positivity
  empty := by
    have h0 : DependsOnFirst 0 ∅ := fun _ _ _ ↦ Iff.rfl
    rw [fairCoinContent_eq h0]
    simp only [coinRatio, coinCount, Finset.univ_unique, mem_empty_iff_false, Finset.filter_false,
        Finset.card_empty, CharP.cast_eq_zero, pow_zero, div_one]
  univ := by
    have h0 : DependsOnFirst 0 Set.univ := fun _ _ _ ↦ Iff.rfl
    rw [fairCoinContent_eq h0]
    simp only [coinRatio, coinCount, Finset.univ_unique, mem_univ, Finset.filter_true,
        Finset.card_singleton, Nat.cast_one, pow_zero, ne_eq, one_ne_zero, not_false_eq_true,
        div_self]
  add_disjoint C₁ C₂ hC₁ hC₂ hdisj := by
    classical
    obtain ⟨N₁, hN₁⟩ := exists_dependsOnFirst hC₁
    obtain ⟨N₂, hN₂⟩ := exists_dependsOnFirst hC₂
    let N := max N₁ N₂
    have h1 : DependsOnFirst N C₁ :=
      fun x y hxy ↦ hN₁ fun i hi ↦ hxy i (lt_of_lt_of_le hi (le_max_left N₁ N₂))
    have h2 : DependsOnFirst N C₂ :=
      fun x y hxy ↦ hN₂ fun i hi ↦ hxy i (lt_of_lt_of_le hi (le_max_right N₁ N₂))
    have h12 : DependsOnFirst N (C₁ ∪ C₂) := fun x y hxy ↦ or_congr (h1 hxy) (h2 hxy)
    rw [fairCoinContent_eq h12, fairCoinContent_eq h1, fairCoinContent_eq h2]
    dsimp only [coinRatio]
    rw [← add_div, ← Nat.cast_add]
    congr 2
    let f1 : Finset (Fin N → Bool) := Finset.univ.filter fun w ↦ padFin N w ∈ C₁
    let f2 : Finset (Fin N → Bool) := Finset.univ.filter fun w ↦ padFin N w ∈ C₂
    have hdj : Disjoint f1 f2 := by
      rw [Finset.disjoint_left]
      intro w hw1 hw2
      exact disjoint_left.1 hdisj (Finset.mem_filter.1 hw1).2 (Finset.mem_filter.1 hw2).2
    have hun : (Finset.univ.filter fun w : Fin N → Bool ↦ padFin N w ∈ C₁ ∪ C₂) = f1 ∪ f2 := by
      ext w; simp only [mem_union, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_union,
          f1, f2]
    have hc1 : coinCount N C₁ = f1.card := by unfold coinCount; convert rfl
    have hc2 : coinCount N C₂ = f2.card := by unfold coinCount; convert rfl
    have hc12 : coinCount N (C₁ ∪ C₂) = (f1 ∪ f2).card := by
      rw [← hun]; unfold coinCount; convert rfl
    rw [hc12, hc1, hc2, Finset.card_union_of_disjoint hdj]
  support C hC := by
    classical
    obtain ⟨N, hN⟩ := exists_dependsOnFirst hC
    rw [fairCoinContent_eq hN, inter_univ]
    dsimp only [coinRatio]
    have hpow : (0 : ℝ) < (2 : ℝ) ^ N := by positivity
    rw [div_pos_iff_of_pos_right hpow, Nat.cast_pos]
    let f : Finset (Fin N → Bool) := Finset.univ.filter fun w ↦ padFin N w ∈ C
    have hcf : coinCount N C = f.card := by unfold coinCount; convert rfl
    rw [hcf, Finset.card_pos]
    constructor
    · rintro ⟨w, hw⟩
      exact ⟨padFin N w, (Finset.mem_filter.1 hw).2⟩
    · rintro ⟨x, hx⟩
      refine ⟨fun i : Fin N ↦ x.1 i.val, Finset.mem_filter.2 ⟨Finset.mem_univ _, ?_⟩⟩
      exact (hN (x := padFin N (fun i : Fin N ↦ x.1 i.val)) (y := x)
        (fun i hi ↦ by simp [padFin, hi])).2 hx

/-- Every Cantor fiber `{x | x.1 = c}` has fair-coin outer measure `0`. -/
private theorem outerMeasure_cantorFiber_eq_zero (c : Cantor) :
    outerMeasure ⊥ fairCoinContent {x : Ambient | x.1 = c} = 0 := by
  classical
  apply le_antisymm _ (outerMeasure_nonneg isContentBelow_fairCoinContent _)
  have hle : ∀ N : ℕ, outerMeasure ⊥ fairCoinContent {x : Ambient | x.1 = c} ≤ (1 / 2 : ℝ) ^ N := by
    intro N
    let C : Set Ambient := {x : Ambient | ∀ i < N, x.1 i = c i}
    have hCcl : IsClopenBelow ⊥ C := by
      have hEq : C = cyl ((Finset.range N).image fun i ↦ (i, c i)) ∅ := by
        ext x
        simp only [C, cyl, mem_ofPred_eq, Finset.mem_image, Finset.mem_range, Finset.notMem_empty,
          IsEmpty.forall_iff, imp_true_iff, and_true]
        constructor
        · rintro h _ ⟨i, hi, rfl⟩; exact h i hi
        · intro h i hi; exact h (i, c i) ⟨i, hi, rfl⟩
      rw [hEq]
      exact ⟨isClopen_cyl _ _, satBelow_cyl _ _ fun _ h ↦ False.elim (Finset.notMem_empty _ h)⟩
    have hdep : DependsOnFirst N C := fun x y hxy ↦ by
      simp only [C, mem_ofPred_eq]
      exact forall₂_congr fun i hi ↦ by rw [hxy i hi]
    have hsub : {x : Ambient | x.1 = c} ⊆ C := fun x hx i _ ↦ congrFun hx i
    have hcnt : coinCount N C = 1 := by
      let f : Finset (Fin N → Bool) := Finset.univ.filter fun w ↦ padFin N w ∈ C
      have hcf : coinCount N C = f.card := by unfold coinCount; convert rfl
      rw [hcf]
      have hf : f = {fun i : Fin N ↦ c i.val} := by
        ext w
        simp only [f, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton, C,
          mem_ofPred_eq]
        constructor
        · intro hw
          funext i
          simpa only [padFin, i.isLt, ↓reduceDIte, Fin.eta] using hw i.val i.isLt
        · rintro rfl i hi
          simp only [padFin, dite_eq_ite, Bool.ite_false_right, hi, decide_true, Bool.true_and]
      rw [hf, Finset.card_singleton]
    calc outerMeasure ⊥ fairCoinContent {x : Ambient | x.1 = c}
        ≤ outerMeasure ⊥ fairCoinContent C := outerMeasure_mono isContentBelow_fairCoinContent hsub
      _ = fairCoinContent C := outerMeasure_clopen isContentBelow_fairCoinContent hCcl
      _ = coinRatio N C := fairCoinContent_eq hdep
      _ = (1 / 2 : ℝ) ^ N := by simp only [coinRatio, hcnt, Nat.cast_one, one_div, inv_pow]
  by_contra hnot
  have hpos : 0 < outerMeasure ⊥ fairCoinContent {x : Ambient | x.1 = c} :=
    lt_of_not_ge hnot
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hpos (by norm_num : (1 / 2 : ℝ) < 1)
  linarith [hle N]

/-! ### Combinatorial CH schedule -/

/-- Cofinal CH enumeration of all `(stage, open-code)` pairs on `OmegaOne`. -/
private structure KunenData where
  /-- Cofinal schedule assigning to each stage `α` a pair `(γ, S)` coding a closed set below `γ`. -/
  sched : OmegaOne → OmegaOne × Set ℕ
  /-- Every `(γ, S)` appears unboundedly often along `OmegaOne`. -/
  sched_cofinal : ∀ (γ : OmegaOne) (S : Set ℕ) (μ : OmegaOne), ∃ α, μ < α ∧ sched α = (γ, S)

private theorem mk_omegaOne : #OmegaOne = Cardinal.aleph.{0} 1 := by
  change #(ω₁ : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

private theorem exists_kunenData (h : ContinuumHypothesis) : Nonempty KunenData := by
  have hmkO : #OmegaOne = ℵ₁ := mk_omegaOne
  have hmkS : #(Set ℕ) = ℵ₁ := by
    rw [Cardinal.mk_set_nat]
    exact h
  have hmkProd : #((OmegaOne × Set ℕ) × OmegaOne) = ℵ₁ := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id, hmkO, hmkS]
    rw [Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le,
      Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le]
  obtain ⟨e⟩ := Cardinal.eq.1 (hmkO.trans hmkProd.symm)
  refine ⟨⟨fun α ↦ (e α).1, fun γ S μ ↦ ?_⟩⟩
  by_contra hnot
  push Not at hnot
  let Hits : Set OmegaOne := {α | (e α).1 = (γ, S)}
  have hHsub : Hits ⊆ Iic μ := fun α hα ↦ not_lt.1 fun hlt ↦ hnot α hlt hα
  have hHcnt : Hits.Countable := (OmegaOne.countable_Iic μ).mono hHsub
  have hinj : Injective (fun δ : OmegaOne ↦ (⟨e.symm ((γ, S), δ), by simp [Hits]⟩ : Hits)) :=
    fun _ _ hEq ↦ congrArg Prod.snd (e.symm.injective (congrArg Subtype.val hEq))
  have hle : ℵ₁ ≤ ℵ₀ := by
    rw [← hmkO]
    exact (Cardinal.mk_le_of_injective hinj).trans
      (Cardinal.mk_le_aleph0_iff.2 hHcnt.to_subtype)
  exact Cardinal.aleph0_lt_aleph_one.not_ge hle

/-- The closed `SatBelow α` set scheduled at stage `α`. -/
private def schedClosed (D : KunenData) (α : OmegaOne) : Set Ambient :=
  if (D.sched α).1 ≤ α then closedFromCode (D.sched α).1 (D.sched α).2 else ∅

private theorem isClosed_schedClosed (D : KunenData) (α : OmegaOne) :
    IsClosed (schedClosed D α) := by
  dsimp only [schedClosed]
  split_ifs
  · exact isClosed_closedFromCode _ _
  · exact isClosed_empty

private theorem satBelow_schedClosed (D : KunenData) (α : OmegaOne) :
    SatBelow α (schedClosed D α) := by
  dsimp only [schedClosed]
  split_ifs with hle
  · exact satBelow_mono hle (satBelow_closedFromCode _ _)
  · exact satBelow_empty α

private theorem exists_stage_schedClosed_eq (D : KunenData) {γ : OmegaOne} {F : Set Ambient}
    (hFc : IsClosed F) (hFsat : SatBelow γ F) (μ : OmegaOne) :
    ∃ α > max μ γ, schedClosed D α = F := by
  obtain ⟨S, hS⟩ := exists_code_eq_closed hFc hFsat
  obtain ⟨α, hα, hsched⟩ := D.sched_cofinal γ S (max μ γ)
  have hγα : γ ≤ α := (le_max_right μ γ).trans hα.le
  refine ⟨α, hα, ?_⟩
  dsimp only [schedClosed]
  rw [hsched, ite_eq_left_iff.2 (fun h ↦ False.elim (h hγα)), hS]

/-! ### Transfinite construction of the projective system `(Y α, ν α, C α)` -/

/-- State produced at each stage `α : OmegaOne`. -/
private structure StageState where
  /-- Stage-`α` closed subset of `Ambient`, saturated below `α`. -/
  Y : Set Ambient
  /-- Stage-`α` clopen probability content supported on `Y`. -/
  ν : Set Ambient → ℝ
  /-- Stage-`α` splitting subset `C ⊆ Y` where coordinate `α` is allowed to take `true`. -/
  C : Set Ambient

/-- Successor step for the clopen content: split weight on `C` equally between `false` and `true`.
-/
private def succContent (γ : OmegaOne) (νγ : Set Ambient → ℝ) (Cγ : Set Ambient)
    (B : Set Ambient) : ℝ :=
  outerMeasure γ νγ (slice γ false B \ Cγ) +
    (1 / 2 : ℝ) * outerMeasure γ νγ (slice γ false B ∩ Cγ) +
    (1 / 2 : ℝ) * outerMeasure γ νγ (slice γ true B ∩ Cγ)

/-- Successor step for the closed space: `Y (succ γ) = (Y γ × {false}) ∪ (C γ × {true})`. -/
private def succY (γ : OmegaOne) (Yγ Cγ : Set Ambient) : Set Ambient :=
  (Yγ ∩ {x : Ambient | x.2 γ = false}) ∪ (Cγ ∩ {x : Ambient | x.2 γ = true})

private theorem isClosed_succY {γ : OmegaOne} {Yγ Cγ : Set Ambient}
    (hY : IsClosed Yγ) (hC : IsClosed Cγ) : IsClosed (succY γ Yγ Cγ) := by
  have hf : IsClosed {x : Ambient | x.2 γ = false} :=
    isClosed_eq ((continuous_apply γ).comp continuous_snd) continuous_const
  have ht : IsClosed {x : Ambient | x.2 γ = true} :=
    isClosed_eq ((continuous_apply γ).comp continuous_snd) continuous_const
  exact (hY.inter hf).union (hC.inter ht)

private theorem satBelow_succY {γ : OmegaOne} {Yγ Cγ : Set Ambient}
    (hY : SatBelow γ Yγ) (hC : SatBelow γ Cγ) : SatBelow (Order.succ γ) (succY γ Yγ Cγ) := by
  intro x y hxy
  have hxyγ : Agree γ x y := agree_mono (Order.le_succ γ) hxy
  have hγeq : x.2 γ = y.2 γ := hxy.2 γ (Order.lt_succ γ)
  simp only [succY, mem_union, mem_inter_iff, mem_ofPred_eq, hγeq]
  exact or_congr (and_congr (hY hxyγ) Iff.rfl) (and_congr (hC hxyγ) Iff.rfl)

private theorem succY_subset {γ : OmegaOne} {Yγ Cγ : Set Ambient} (hCY : Cγ ⊆ Yγ) :
    succY γ Yγ Cγ ⊆ Yγ := by
  rintro x (⟨hxY, _⟩ | ⟨hxC, _⟩)
  · exact hxY
  · exact hCY hxC

private theorem isContentBelow_succ {γ : OmegaOne} {Yγ Cγ : Set Ambient} {νγ : Set Ambient → ℝ}
    (hYsat : SatBelow γ Yγ) (hνγ : IsContentBelow γ Yγ νγ)
    (hCc : IsClosed Cγ) (hCsat : SatBelow γ Cγ)
    (hCsupp : ∀ B, IsClopenBelow γ B → (B ∩ Cγ).Nonempty → 0 < outerMeasure γ νγ (B ∩ Cγ)) :
    IsContentBelow (Order.succ γ) (succY γ Yγ Cγ) (succContent γ νγ Cγ) where
  nonneg B _ := by
    dsimp only [succContent]
    have h1 := outerMeasure_nonneg hνγ (slice γ false B \ Cγ)
    have h2 := outerMeasure_nonneg hνγ (slice γ false B ∩ Cγ)
    have h3 := outerMeasure_nonneg hνγ (slice γ true B ∩ Cγ)
    linarith
  empty := by
    simp only [succContent, slice_empty, empty_sdiff, outerMeasure_empty hνγ, one_div,
        empty_subset, inf_of_le_left, mul_zero, add_zero]
  univ := by
    dsimp only [succContent]
    rw [slice_univ, slice_univ]
    have h1 := outerMeasure_sdiff_add_inter_closed hνγ (isClopenBelow_univ γ) hCc hCsat
    rw [hνγ.univ] at h1
    linarith
  add_disjoint B₁ B₂ hB₁ hB₂ hdisj := by
    dsimp only [succContent]
    rw [slice_union, slice_union]
    have hB₁f := isClopenBelow_slice false hB₁
    have hB₁t := isClopenBelow_slice true hB₁
    have hdjf := slice_disjoint γ false hdisj
    have hdjt := slice_disjoint γ true hdisj
    have h1 : outerMeasure γ νγ ((slice γ false B₁ ∪ slice γ false B₂) \ Cγ) =
        outerMeasure γ νγ (slice γ false B₁ \ Cγ) + outerMeasure γ νγ (slice γ false B₂ \ Cγ) := by
      simpa only [sdiff_eq] using outerMeasure_inter_union_clopen hνγ Cγᶜ hB₁f hdjf
    have h2 := outerMeasure_inter_union_clopen hνγ Cγ hB₁f hdjf
    have h3 := outerMeasure_inter_union_clopen hνγ Cγ hB₁t hdjt
    linarith
  support B hB := by
    have hBf := isClopenBelow_slice false hB
    have hBt := isClopenBelow_slice true hB
    have h1 := outerMeasure_sdiff_add_inter_closed hνγ hBf hCc hCsat
    have hnn1 := outerMeasure_nonneg hνγ (slice γ false B \ Cγ)
    have hnn2 := outerMeasure_nonneg hνγ (slice γ false B ∩ Cγ)
    have hnn3 := outerMeasure_nonneg hνγ (slice γ true B ∩ Cγ)
    constructor
    · intro hpos
      dsimp only [succContent] at hpos
      by_cases hf : 0 < νγ (slice γ false B)
      · obtain ⟨y, hyB, hyY⟩ := (hνγ.support _ hBf).1 hf
        let x : Ambient := (y.1, Function.update y.2 γ false)
        have hxy : Agree γ x y := ⟨rfl, fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _⟩
        exact ⟨x, hyB, Or.inl ⟨(hYsat hxy).2 hyY, Function.update_self γ false y.2⟩⟩
      · have hν0 : νγ (slice γ false B) = 0 :=
          le_antisymm (not_lt.1 hf) (hνγ.nonneg _ hBf)
        have htpos : 0 < outerMeasure γ νγ (slice γ true B ∩ Cγ) := by linarith
        have htne : (slice γ true B ∩ Cγ).Nonempty := by
          by_contra hempty
          rw [not_nonempty_iff_eq_empty] at hempty
          rw [hempty, outerMeasure_empty hνγ] at htpos
          exact lt_irrefl 0 htpos
        obtain ⟨y, hyB, hyC⟩ := htne
        let x : Ambient := (y.1, Function.update y.2 γ true)
        have hxy : Agree γ x y := ⟨rfl, fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _⟩
        exact ⟨x, hyB, Or.inr ⟨(hCsat hxy).2 hyC, Function.update_self γ true y.2⟩⟩
    · rintro ⟨x, hxB, ⟨hxY, hxf⟩ | ⟨hxC, hxt⟩⟩
      · have hxf_mem : x ∈ slice γ false B := by
          change (x.1, Function.update x.2 γ false) ∈ B
          have hupd : Function.update x.2 γ false = x.2 :=
            Function.update_eq_self_iff.2 (show false = x.2 γ from Eq.symm hxf)
          rw [hupd]
          exact hxB
        have hfpos : 0 < νγ (slice γ false B) := (hνγ.support _ hBf).2 ⟨x, hxf_mem, hxY⟩
        dsimp only [succContent]
        linarith
      · have hxt_mem : x ∈ slice γ true B := by
          change (x.1, Function.update x.2 γ true) ∈ B
          have hupd : Function.update x.2 γ true = x.2 :=
            Function.update_eq_self_iff.2 (show true = x.2 γ from Eq.symm hxt)
          rw [hupd]
          exact hxB
        have htpos : 0 < outerMeasure γ νγ (slice γ true B ∩ Cγ) :=
          hCsupp (slice γ true B) hBt ⟨x, hxt_mem, hxC⟩
        dsimp only [succContent]
        linarith

private theorem succContent_extends {γ : OmegaOne} {Yγ Cγ : Set Ambient} {νγ : Set Ambient → ℝ}
    (hνγ : IsContentBelow γ Yγ νγ) (hCc : IsClosed Cγ) (hCsat : SatBelow γ Cγ)
    {B : Set Ambient} (hB : IsClopenBelow γ B) :
    succContent γ νγ Cγ B = νγ B := by
  dsimp only [succContent]
  rw [slice_eq_self false hB.2, slice_eq_self true hB.2]
  have h1 := outerMeasure_sdiff_add_inter_closed hνγ hB hCc hCsat
  linarith

/-- Choose the splitting subset `C` at stage `α` given `(Y, ν)` and the union `N` of earlier
scheduled null sets. -/
private def chooseSplit (D : KunenData) (α : OmegaOne) (Y : Set Ambient) (ν : Set Ambient → ℝ)
    (N : Set Ambient) : Set Ambient :=
  open Classical in
  if h : ∃ C : Set Ambient,
      IsClosed C ∧ SatBelow α C ∧ C ⊆ (Y ∩ schedClosed D α) \ N ∧ 0 < outerMeasure α ν C ∧
      ∀ B, IsClopenBelow α B → (B ∩ C).Nonempty → 0 < outerMeasure α ν (B ∩ C) then
    h.choose
  else ∅

/-- Well-founded recursion building `stage D α : StageState` along `OmegaOne`. -/
private def stage (D : KunenData) : OmegaOne → StageState :=
  open Classical in
  wellFounded_lt.fix fun α rec ↦
    let pair : Set Ambient × (Set Ambient → ℝ) :=
      if α = ⊥ then
        (Set.univ, fairCoinContent)
      else if hsucc : ∃ γ : OmegaOne, α = Order.succ γ then
        let γ := hsucc.choose
        have hγα : γ < α := hsucc.choose_spec ▸ Order.lt_succ γ
        let st := rec γ hγα
        (succY γ st.Y st.C, succContent γ st.ν st.C)
      else
        let Ylim : Set Ambient := ⋂ β : Iio α, (rec β.val β.property).Y
        let νlim : Set Ambient → ℝ := fun B ↦
          if h : ∃ β : Iio α, IsClopenBelow β.val B then
            (rec h.choose.val h.choose.property).ν B
          else 0
        (Ylim, νlim)
    let N : Set Ambient :=
      ⋃ β : {β : Iio α // outerMeasure β.val (rec β.val β.property).ν (schedClosed D β.val) = 0},
        schedClosed D β.val.val
    let C := chooseSplit D α pair.1 pair.2 N
    ⟨pair.1, pair.2, C⟩

/-- The stage-`α` closed space `Y α`. -/
private abbrev stageY (D : KunenData) (α : OmegaOne) : Set Ambient := (stage D α).Y

/-- The stage-`α` clopen probability content `ν α`. -/
private abbrev stageNu (D : KunenData) (α : OmegaOne) : Set Ambient → ℝ := (stage D α).ν

/-- The stage-`α` splitting subset `C α`. -/
private abbrev stageC (D : KunenData) (α : OmegaOne) : Set Ambient := (stage D α).C

/-- The union of earlier scheduled closed sets of outer measure `0` before stage `α`. -/
private def nullUnion (D : KunenData) (α : OmegaOne) : Set Ambient :=
  ⋃ β : {β : Iio α // outerMeasure β.val (stageNu D β.val) (schedClosed D β.val) = 0},
    schedClosed D β.val.val

private theorem stageY_bot (D : KunenData) : stageY D ⊥ = Set.univ := by
  dsimp only [stageY, stage]
  rw [WellFounded.fix_eq]
  simp only [↓reduceIte]

private theorem stageNu_bot (D : KunenData) : stageNu D ⊥ = fairCoinContent := by
  dsimp only [stageNu, stage]
  rw [WellFounded.fix_eq]
  simp only [↓reduceIte]

private theorem stageY_succ (D : KunenData) (γ : OmegaOne) :
    stageY D (Order.succ γ) = succY γ (stageY D γ) (stageC D γ) := by
  have h0 : Order.succ γ ≠ ⊥ := (Order.lt_succ γ).ne_bot
  have hsucc : ∃ δ : OmegaOne, Order.succ γ = Order.succ δ := ⟨γ, rfl⟩
  have hδ : hsucc.choose = γ := Order.succ_injective hsucc.choose_spec.symm
  dsimp only [stageY, stage]
  rw [WellFounded.fix_eq, ite_eq_right_iff.2 (fun h ↦ False.elim (h0 h)),
    dite_eq_left_of_eq_true (eq_true hsucc)]
  change succY hsucc.choose (stageY D hsucc.choose) (stageC D hsucc.choose) =
    succY γ (stageY D γ) (stageC D γ)
  rw [hδ]

private theorem stageNu_succ (D : KunenData) (γ : OmegaOne) :
    stageNu D (Order.succ γ) = succContent γ (stageNu D γ) (stageC D γ) := by
  have h0 : Order.succ γ ≠ ⊥ := (Order.lt_succ γ).ne_bot
  have hsucc : ∃ δ : OmegaOne, Order.succ γ = Order.succ δ := ⟨γ, rfl⟩
  have hδ : hsucc.choose = γ := Order.succ_injective hsucc.choose_spec.symm
  dsimp only [stageNu, stage]
  rw [WellFounded.fix_eq, ite_eq_right_iff.2 (fun h ↦ False.elim (h0 h)),
    dite_eq_left_of_eq_true (eq_true hsucc)]
  change succContent hsucc.choose (stageNu D hsucc.choose) (stageC D hsucc.choose) =
    succContent γ (stageNu D γ) (stageC D γ)
  rw [hδ]

private theorem stageY_limit (D : KunenData) {lam : OmegaOne} (hlim : IsSuccLimit lam) :
    stageY D lam = ⋂ β : Iio lam, stageY D β.val := by
  have h0 : lam ≠ ⊥ := fun h ↦ hlim.not_isMin (h ▸ isMin_bot)
  have hns : ¬ ∃ γ : OmegaOne, lam = Order.succ γ := by
    rintro ⟨γ, rfl⟩
    exact Order.not_isSuccLimit_succ γ hlim
  dsimp only [stageY, stage]
  rw [WellFounded.fix_eq, ite_eq_right_iff.2 (fun h ↦ False.elim (h0 h)),
    dite_eq_right_of_eq_false (eq_false hns)]

private theorem stageNu_limit (D : KunenData) {lam : OmegaOne} (hlim : IsSuccLimit lam)
    (B : Set Ambient) :
    stageNu D lam B =
      open Classical in
      if h : ∃ β : Iio lam, IsClopenBelow β.val B then stageNu D h.choose.val B else 0 := by
  have h0 : lam ≠ ⊥ := fun h ↦ hlim.not_isMin (h ▸ isMin_bot)
  have hns : ¬ ∃ γ : OmegaOne, lam = Order.succ γ := by
    rintro ⟨γ, rfl⟩
    exact Order.not_isSuccLimit_succ γ hlim
  dsimp only [stageNu, stage]
  rw [WellFounded.fix_eq, ite_eq_right_iff.2 (fun h ↦ False.elim (h0 h)),
    dite_eq_right_of_eq_false (eq_false hns)]

private theorem stageC_eq (D : KunenData) (α : OmegaOne) :
    stageC D α = chooseSplit D α (stageY D α) (stageNu D α) (nullUnion D α) := by
  dsimp only [stageC, stageY, stageNu, nullUnion, stage]
  conv_lhs => rw [WellFounded.fix_eq]
  conv_rhs =>
    arg 3
    rw [WellFounded.fix_eq]
  conv_rhs =>
    arg 4
    rw [WellFounded.fix_eq]

/-- Complete transfinite invariant maintained at every stage `α : OmegaOne`. -/
private structure StageInv (D : KunenData) (α : OmegaOne) : Prop where
  Y_closed : IsClosed (stageY D α)
  Y_sat : SatBelow α (stageY D α)
  nu_content : IsContentBelow α (stageY D α) (stageNu D α)
  Y_anti : ∀ β ≤ α, stageY D α ⊆ stageY D β
  truncate_mem : ∀ β ≤ α, ∀ x ∈ stageY D β, truncate β x ∈ stageY D α
  nu_extends : ∀ β ≤ α, ∀ B, IsClopenBelow β B → stageNu D α B = stageNu D β B
  C_closed : IsClosed (stageC D α)
  C_sat : SatBelow α (stageC D α)
  C_sub : stageC D α ⊆ (stageY D α ∩ schedClosed D α) \ nullUnion D α
  C_supp : ∀ B, IsClopenBelow α B → (B ∩ stageC D α).Nonempty →
    0 < outerMeasure α (stageNu D α) (B ∩ stageC D α)
  C_nonempty_of_pos : 0 < outerMeasure α (stageNu D α) (schedClosed D α) →
    (stageC D α).Nonempty

private theorem stageInv_all (D : KunenData) : ∀ α : OmegaOne, StageInv D α := by
  intro α
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    -- First establish the `(Y α, ν α)` properties by case split on `α`: `⊥`, successor, or limit.
    have hbase :
        IsClosed (stageY D α) ∧
        SatBelow α (stageY D α) ∧
        IsContentBelow α (stageY D α) (stageNu D α) ∧
        (∀ β ≤ α, stageY D α ⊆ stageY D β) ∧
        (∀ β ≤ α, ∀ x ∈ stageY D β, truncate β x ∈ stageY D α) ∧
        (∀ β ≤ α, ∀ B, IsClopenBelow β B → stageNu D α B = stageNu D β B) := by
      by_cases h0 : α = ⊥
      · subst h0
        rw [stageY_bot, stageNu_bot]
        refine ⟨isClosed_univ, satBelow_univ ⊥, isContentBelow_fairCoinContent, ?_, ?_, ?_⟩
        · intro β hβ; rw [le_bot_iff.1 hβ, stageY_bot]
        · intro β hβ x _; trivial
        · intro β hβ B _; rw [le_bot_iff.1 hβ, stageNu_bot]
      · by_cases hsucc : ∃ γ : OmegaOne, α = Order.succ γ
        · rcases hsucc with ⟨γ, rfl⟩
          have hγlt : γ < Order.succ γ := Order.lt_succ γ
          have hγ := ih γ hγlt
          have hCY : stageC D γ ⊆ stageY D γ :=
            hγ.C_sub.trans (sdiff_subset.trans inter_subset_left)
          rw [stageY_succ, stageNu_succ]
          refine ⟨isClosed_succY hγ.Y_closed hγ.C_closed,
            satBelow_succY hγ.Y_sat hγ.C_sat,
            isContentBelow_succ hγ.Y_sat hγ.nu_content hγ.C_closed hγ.C_sat hγ.C_supp,
            ?_, ?_, ?_⟩
          · intro β hβ
            rcases hβ.eq_or_lt with rfl | hlt
            · rw [stageY_succ]
            · exact (succY_subset hCY).trans (hγ.Y_anti β (Order.le_of_lt_succ hlt))
          · intro β hβ x hx
            rcases hβ.eq_or_lt with rfl | hlt
            · rw [stageY_succ] at hx
              exact (satBelow_succY hγ.Y_sat hγ.C_sat (agree_truncate _ x)).2 hx
            · have hβγ : β ≤ γ := Order.le_of_lt_succ hlt
              refine Or.inl ⟨hγ.truncate_mem β hβγ x hx, ?_⟩
              simp only [truncate, Bool.ite_false_right, mem_ofPred_eq, not_lt.2 hβγ, decide_false,
                  Bool.false_and]
          · intro β hβ B hB
            rcases hβ.eq_or_lt with rfl | hlt
            · rw [stageNu_succ]
            · have hβγ : β ≤ γ := Order.le_of_lt_succ hlt
              rw [succContent_extends hγ.nu_content hγ.C_closed hγ.C_sat
                (isClopenBelow_mono hβγ hB), hγ.nu_extends β hβγ B hB]
        · have hlim : IsSuccLimit α :=
            ⟨fun hmin ↦ h0 (le_antisymm (hmin bot_le) bot_le),
              fun γ hcov ↦ hsucc ⟨γ, hcov.succ_eq.symm⟩⟩
          have hYeq : stageY D α = ⋂ β : Iio α, stageY D β.val := stageY_limit D hlim
          have hYcl : IsClosed (stageY D α) :=
            hYeq ▸ isClosed_iInter fun β ↦ (ih β.val β.property).Y_closed
          have hYsat : SatBelow α (stageY D α) :=
            hYeq ▸ satBelow_iInter fun β ↦ satBelow_mono β.property.le (ih β.val β.property).Y_sat
          have hYanti : ∀ β ≤ α, stageY D α ⊆ stageY D β := by
            intro β hβ
            rcases hβ.eq_or_lt with rfl | hlt
            · exact Subset.rfl
            · rw [hYeq]
              exact iInter_subset (fun δ : Iio α ↦ stageY D δ.val) ⟨β, hlt⟩
          have htrunc : ∀ β ≤ α, ∀ x ∈ stageY D β, truncate β x ∈ stageY D α := by
            intro β hβ x hx
            rcases hβ.eq_or_lt with rfl | hlt
            · exact (hYsat (agree_truncate β x)).2 hx
            · rw [hYeq, mem_iInter]
              intro δ
              rcases le_total β δ.val with hβδ | hδβ
              · exact (ih δ.val δ.property).truncate_mem β hβδ x hx
              · exact (ih β hlt).Y_anti δ.val hδβ
                  ((ih β hlt).truncate_mem β le_rfl x hx)
          have hnu_ext : ∀ β ≤ α, ∀ B, IsClopenBelow β B → stageNu D α B = stageNu D β B := by
            intro β hβ B hB
            rcases hβ.eq_or_lt with rfl | hlt
            · rfl
            · rw [stageNu_limit D hlim]
              have hex : ∃ δ : Iio α, IsClopenBelow δ.val B := ⟨⟨β, hlt⟩, hB⟩
              rw [dite_eq_left_of_eq_true (eq_true hex)]
              let δ := hex.choose
              have hδB : IsClopenBelow δ.val B := hex.choose_spec
              rcases le_total δ.val β with hδβ | hβδ
              · exact ((ih β hlt).nu_extends δ.val hδβ B hδB).symm
              · exact (ih δ.val δ.property).nu_extends β hβδ B hB
          have hnu_content : IsContentBelow α (stageY D α) (stageNu D α) := by
            refine ⟨?_, ?_, ?_, ?_, ?_⟩
            · intro B hB
              obtain ⟨β, hβα, hBβ⟩ := exists_lt_isClopenBelow_of_isSuccLimit hlim hB
              rw [hnu_ext β hβα.le B hBβ]
              exact (ih β hβα).nu_content.nonneg B hBβ
            · have hbot : ⊥ < α := lt_of_le_of_ne bot_le (Ne.symm h0)
              rw [hnu_ext ⊥ hbot.le ∅ (isClopenBelow_empty ⊥)]
              exact (ih ⊥ hbot).nu_content.empty
            · have hbot : ⊥ < α := lt_of_le_of_ne bot_le (Ne.symm h0)
              rw [hnu_ext ⊥ hbot.le Set.univ (isClopenBelow_univ ⊥)]
              exact (ih ⊥ hbot).nu_content.univ
            · intro B₁ B₂ hB₁ hB₂ hdisj
              obtain ⟨β₁, hβ₁, h1⟩ := exists_lt_isClopenBelow_of_isSuccLimit hlim hB₁
              obtain ⟨β₂, hβ₂, h2⟩ := exists_lt_isClopenBelow_of_isSuccLimit hlim hB₂
              let β := max β₁ β₂
              have hβα : β < α := max_lt hβ₁ hβ₂
              have h1' := isClopenBelow_mono (le_max_left β₁ β₂) h1
              have h2' := isClopenBelow_mono (le_max_right β₁ β₂) h2
              rw [hnu_ext β hβα.le (B₁ ∪ B₂) (isClopenBelow_union h1' h2'),
                hnu_ext β hβα.le B₁ h1', hnu_ext β hβα.le B₂ h2']
              exact (ih β hβα).nu_content.add_disjoint B₁ B₂ h1' h2' hdisj
            · intro B hB
              obtain ⟨β, hβα, hBβ⟩ := exists_lt_isClopenBelow_of_isSuccLimit hlim hB
              rw [hnu_ext β hβα.le B hBβ, (ih β hβα).nu_content.support B hBβ]
              constructor
              · rintro ⟨x, hxB, hxY⟩
                refine ⟨truncate β x, (hBβ.2 (agree_truncate β x)).2 hxB,
                  htrunc β hβα.le x hxY⟩
              · rintro ⟨x, hxB, hxY⟩
                exact ⟨x, hxB, hYanti β hβα.le hxY⟩
          exact ⟨hYcl, hYsat, hnu_content, hYanti, htrunc, hnu_ext⟩
    rcases hbase with ⟨hYcl, hYsat, hnu_content, hYanti, htrunc, hnu_ext⟩
    -- Next verify `outerMeasure α (stageNu D α) (nullUnion D α) = 0`.
    have hNzero : outerMeasure α (stageNu D α) (nullUnion D α) = 0 := by
      have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
      refine outerMeasure_iUnion_eq_zero hnu_content fun β ↦ ?_
      apply le_antisymm _ (outerMeasure_nonneg hnu_content _)
      have hle := outerMeasure_le_of_extends β.val.property.le
        (ih β.val.val β.val.property).nu_content hnu_content
        (fun B hB ↦ hnu_ext β.val.val β.val.property.le B hB) (schedClosed D β.val.val)
      linarith [β.property]
    -- Finally verify the properties of `stageC D α`.
    have hCspec :
        IsClosed (stageC D α) ∧
        SatBelow α (stageC D α) ∧
        stageC D α ⊆ (stageY D α ∩ schedClosed D α) \ nullUnion D α ∧
        (∀ B, IsClopenBelow α B → (B ∩ stageC D α).Nonempty →
          0 < outerMeasure α (stageNu D α) (B ∩ stageC D α)) ∧
        (0 < outerMeasure α (stageNu D α) (schedClosed D α) → (stageC D α).Nonempty) := by
      rw [stageC_eq]
      dsimp only [chooseSplit]
      split_ifs with hex
      · have hs := hex.choose_spec
        refine ⟨hs.1, hs.2.1, hs.2.2.1, hs.2.2.2.2, fun _ ↦ ?_⟩
        by_contra hempty
        rw [not_nonempty_iff_eq_empty] at hempty
        have hpos := hs.2.2.2.1
        rw [hempty, outerMeasure_empty hnu_content] at hpos
        exact lt_irrefl 0 hpos
      · refine ⟨isClosed_empty, satBelow_empty α, empty_subset _,
          fun _ _ ⟨_, _, hx⟩ ↦ False.elim hx, fun hpos ↦ ?_⟩
        exfalso
        exact hex (exists_support_subset hYcl hYsat hnu_content
          (isClosed_schedClosed D α) (satBelow_schedClosed D α) hpos hNzero)
    exact ⟨hYcl, hYsat, hnu_content, hYanti, htrunc, hnu_ext,
      hCspec.1, hCspec.2.1, hCspec.2.2.1, hCspec.2.2.2.1, hCspec.2.2.2.2⟩

/-! ### The inverse limit `XSet D` and its core structural theorems -/

/-- The closed inverse limit `⋂ α, stageY D α ⊆ Ambient`. -/
private def XSet (D : KunenData) : Set Ambient :=
  ⋂ α : OmegaOne, stageY D α

private theorem isClosed_XSet (D : KunenData) : IsClosed (XSet D) :=
  isClosed_iInter fun α ↦ (stageInv_all D α).Y_closed

private theorem truncate_mem_XSet (D : KunenData) {β : OmegaOne} {x : Ambient}
    (hx : x ∈ stageY D β) : truncate β x ∈ XSet D := by
  rw [XSet, mem_iInter]
  intro α
  rcases le_total β α with hβα | hαβ
  · exact (stageInv_all D α).truncate_mem β hβα x hx
  · exact (stageInv_all D β).Y_anti α hαβ ((stageInv_all D β).truncate_mem β le_rfl x hx)

/-- If a scheduled closed set at stage `β` has outer measure `0`, then every point of `XSet D`
inside it has coordinate `false` at all stages `γ > β` (in fact at all `γ ≥ β`!). -/
private theorem coord_eq_false_of_null (D : KunenData) {β : OmegaOne}
    (hnull : outerMeasure β (stageNu D β) (schedClosed D β) = 0)
    {x : Ambient} (hxX : x ∈ XSet D) (hxF : x ∈ schedClosed D β) {γ : OmegaOne} (hβγ : β ≤ γ) :
    x.2 γ = false := by
  have hxsucc : x ∈ stageY D (Order.succ γ) := mem_iInter.1 hxX (Order.succ γ)
  rw [stageY_succ] at hxsucc
  rcases hxsucc with ⟨_, hfalse⟩ | ⟨hxC, htrue⟩
  · exact hfalse
  · exfalso
    rcases hβγ.eq_or_lt with rfl | hlt
    · have hCpos : 0 < outerMeasure β (stageNu D β) (Set.univ ∩ stageC D β) :=
        (stageInv_all D β).C_supp Set.univ (isClopenBelow_univ β) ⟨x, trivial, hxC⟩
      have hsub : Set.univ ∩ stageC D β ⊆ schedClosed D β :=
        inter_subset_right.trans ((stageInv_all D β).C_sub.trans
          (sdiff_subset.trans inter_subset_right))
      have hle := outerMeasure_mono (stageInv_all D β).nu_content hsub
      linarith
    · have hnotN : x ∉ nullUnion D γ := ((stageInv_all D γ).C_sub hxC).2
      exact hnotN (mem_iUnion.2 ⟨⟨⟨β, hlt⟩, hnull⟩, hxF⟩)

/-- Every point of `XSet D` has countable support in `OmegaOne`: its Cantor projection `{x.1}` is
a scheduled null set at some stage `β`, forcing `x.2 γ = false` for all `γ ≥ β`. -/
private theorem countable_support_XSet (D : KunenData) {x : Ambient} (hx : x ∈ XSet D) :
    {γ : OmegaOne | x.2 γ = true}.Countable := by
  let F : Set Ambient := {y : Ambient | y.1 = x.1}
  have hFc : IsClosed F := isClosed_singleton.preimage continuous_fst
  have hFsat : SatBelow ⊥ F := fun _ _ hxy ↦ by simp only [mem_ofPred_eq, hxy.1, F]
  obtain ⟨β, _, hβeq⟩ := exists_stage_schedClosed_eq D hFc hFsat ⊥
  have hnull : outerMeasure β (stageNu D β) (schedClosed D β) = 0 := by
    rw [hβeq]
    apply le_antisymm _ (outerMeasure_nonneg (stageInv_all D β).nu_content F)
    have hle := outerMeasure_le_of_extends (bot_le (a := β))
      (stageInv_all D ⊥).nu_content (stageInv_all D β).nu_content
      (fun B hB ↦ (stageInv_all D β).nu_extends ⊥ bot_le B hB) F
    rw [stageNu_bot] at hle
    exact hle.trans_eq (outerMeasure_cantorFiber_eq_zero x.1)
  have hsub : {γ : OmegaOne | x.2 γ = true} ⊆ Iio β := by
    intro γ hγ
    by_contra hge
    have hfalse := coord_eq_false_of_null D hnull hx (hβeq.symm ▸ (rfl : x ∈ F)) (not_lt.1 hge)
    exact Bool.false_ne_true (hfalse.symm.trans hγ)
  exact (OmegaOne.countable_Iio β).mono hsub

/-- `XSet D` is not separable: any countable subset lies below some stage `μ`, and at a later stage
`α > μ` where `Set.univ` is scheduled, every element of the countable set has coordinate `false`
while `stageC D α` is nonempty and yields a point of `XSet D` with coordinate `true`. -/
private theorem not_separableSpace_XSet (D : KunenData) : ¬ SeparableSpace (XSet D) := by
  intro hsep
  obtain ⟨S, hSc, hSd⟩ := exists_countable_dense (XSet D)
  have hstage : ∀ s : S, ∃ β : OmegaOne,
      schedClosed D β = {y : Ambient | y.1 = s.val.val.1} := fun s ↦ by
    let F : Set Ambient := {y : Ambient | y.1 = s.val.val.1}
    have hFc : IsClosed F := isClosed_singleton.preimage continuous_fst
    have hFsat : SatBelow ⊥ F := fun _ _ hxy ↦ by simp only [mem_ofPred_eq, hxy.1, F]
    obtain ⟨β, _, hβ⟩ := exists_stage_schedClosed_eq D hFc hFsat ⊥
    exact ⟨β, hβ⟩
  choose βOf hβOf using hstage
  have : Countable S := hSc.to_subtype
  obtain ⟨μ, hμ⟩ := OmegaOne.bddAbove_of_countable (countable_range βOf)
  obtain ⟨α, hαgt, hαeq⟩ := exists_stage_schedClosed_eq D isClosed_univ (satBelow_univ ⊥) μ
  have hμα : μ < α := lt_of_le_of_lt (le_max_left μ ⊥) hαgt
  have hαpos : 0 < outerMeasure α (stageNu D α) (schedClosed D α) := by
    rw [hαeq, outerMeasure_clopen (stageInv_all D α).nu_content (isClopenBelow_univ α),
      (stageInv_all D α).nu_content.univ]
    norm_num
  obtain ⟨y, hyC⟩ := (stageInv_all D α).C_nonempty_of_pos hαpos
  let z0 : Ambient := (y.1, Function.update y.2 α true)
  have hz0y : Agree α z0 y := ⟨rfl, fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _⟩
  have hz0Y : z0 ∈ stageY D (Order.succ α) := by
    rw [stageY_succ]
    exact Or.inr ⟨((stageInv_all D α).C_sat hz0y).2 hyC, Function.update_self α true y.2⟩
  let z : XSet D := ⟨truncate (Order.succ α) z0, truncate_mem_XSet D hz0Y⟩
  have hzα : z.val.2 α = true := by
    simp only [truncate, lt_succ_iff, Bool.ite_false_right, Std.le_refl, decide_true, update_self,
        Bool.and_self, z, z0]
  let W : Set (XSet D) := {x : XSet D | x.val.2 α = true}
  have hWo : IsOpen W := by
    change IsOpen ((fun x : XSet D ↦ x.val.2 α) ⁻¹' {true})
    exact (isOpen_discrete ({true} : Set Bool)).preimage
      (((continuous_apply α).comp continuous_snd).comp continuous_subtypeVal)
  obtain ⟨d, hdW, hdS⟩ := hSd.inter_open_nonempty W hWo ⟨z, hzα⟩
  have hβd_le : βOf ⟨d, hdS⟩ ≤ α := (hμ ⟨⟨d, hdS⟩, rfl⟩).trans hμα.le
  have hnull : outerMeasure (βOf ⟨d, hdS⟩) (stageNu D (βOf ⟨d, hdS⟩))
      (schedClosed D (βOf ⟨d, hdS⟩)) = 0 := by
    rw [hβOf ⟨d, hdS⟩]
    apply le_antisymm _ (outerMeasure_nonneg (stageInv_all D _).nu_content _)
    have hle := outerMeasure_le_of_extends (bot_le (a := βOf ⟨d, hdS⟩))
      (stageInv_all D ⊥).nu_content (stageInv_all D _).nu_content
      (fun B hB ↦ (stageInv_all D _).nu_extends ⊥ bot_le B hB) {y : Ambient | y.1 = d.val.1}
    rw [stageNu_bot] at hle
    exact hle.trans_eq (outerMeasure_cantorFiber_eq_zero d.val.1)
  have hfalse : d.val.2 α = false :=
    coord_eq_false_of_null D hnull d.property (by rw [hβOf ⟨d, hdS⟩]; rfl) hβd_le
  exact Bool.false_ne_true (hfalse.symm.trans hdW)

/-- Every open neighbourhood of `x` in `XSet D` contains a basic clopen cylinder below some
stage `α` containing `x`. -/
private theorem exists_clopenBelow_mem_open (D : KunenData) {W : Set (XSet D)} {x : XSet D}
    (hWo : IsOpen W) (hxW : x ∈ W) :
    ∃ (α : OmegaOne) (B : Set Ambient),
      IsClopenBelow α B ∧ x.val ∈ B ∧ Subtype.val ⁻¹' B ⊆ W := by
  classical
  obtain ⟨U, hUo, rfl⟩ := isOpen_induced_iff.1 hWo
  obtain ⟨I, J, hsub⟩ := exists_cyl_subset hUo hxW
  let α : OmegaOne := Order.succ (J.sup id)
  let B : Set Ambient := cyl (I.image fun n ↦ (n, x.val.1 n)) (J.image fun ξ ↦ (ξ, x.val.2 ξ))
  have hB : IsClopenBelow α B := by
    refine ⟨isClopen_cyl _ _, satBelow_cyl _ _ fun q hq ↦ ?_⟩
    rcases Finset.mem_image.1 hq with ⟨ξ, hξJ, rfl⟩
    exact Order.lt_succ_of_le (Finset.le_sup (f := id) hξJ)
  have hxB : x.val ∈ B := ⟨fun p hp ↦ by rcases Finset.mem_image.1 hp with ⟨n, _, rfl⟩; rfl,
    fun q hq ↦ by rcases Finset.mem_image.1 hq with ⟨ξ, _, rfl⟩; rfl⟩
  exact ⟨α, B, hB, hxB, fun y hy ↦ hsub hy⟩

/-- Every nonempty open subset of `XSet D` contains a basic clopen cylinder below some stage `α`
whose intersection with `XSet D` is nonempty. -/
private theorem exists_clopenBelow_subset_open (D : KunenData) {W : Set (XSet D)}
    (hWo : IsOpen W) (hWne : W.Nonempty) :
    ∃ (α : OmegaOne) (B : Set Ambient),
      IsClopenBelow α B ∧ (B ∩ XSet D).Nonempty ∧ Subtype.val ⁻¹' B ⊆ W := by
  obtain ⟨x, hxW⟩ := hWne
  obtain ⟨α, B, hB, hxB, hsub⟩ := exists_clopenBelow_mem_open D hWo hxW
  exact ⟨α, B, hB, ⟨x.val, hxB, x.property⟩, hsub⟩

/-- `XSet D` satisfies the countable chain condition via the finitely additive clopen contents
`stageNu D α`. -/
private theorem ccc_XSet (D : KunenData) :
    ∀ S : Set (Set (XSet D)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  classical
  intro S hSo hSdisj
  have hpick : ∀ s : S, ∃ (α : OmegaOne) (B : Set Ambient),
      IsClopenBelow α B ∧ (B ∩ XSet D).Nonempty ∧ Subtype.val ⁻¹' B ⊆ s.val :=
    fun s ↦ exists_clopenBelow_subset_open D (hSo s.val s.property).1 (hSo s.val s.property).2
  choose αOf BOf hBcl hBne hBsub using hpick
  have hpos : ∀ s : S, 0 < stageNu D (αOf s) (BOf s) := fun s ↦ by
    obtain ⟨x, hxB, hxX⟩ := hBne s
    exact ((stageInv_all D (αOf s)).nu_content.support (BOf s) (hBcl s)).2
      ⟨x, hxB, mem_iInter.1 hxX (αOf s)⟩
  let Level : ℕ → Set S := fun n ↦ {s : S | (1 / ((n : ℝ) + 1)) ≤ stageNu D (αOf s) (BOf s)}
  have hLevel_fin : ∀ n : ℕ, (Level n).Finite := by
    intro n
    by_contra hinf
    obtain ⟨F, hFsub, hFcard⟩ :=
      Set.Infinite.exists_subset_card_eq (Set.not_finite.1 hinf) (n + 2)
    let β : OmegaOne := F.sup αOf
    have hBβ : ∀ s ∈ F, IsClopenBelow β (BOf s) := fun s hsF ↦
      isClopenBelow_mono (Finset.le_sup (f := αOf) hsF) (hBcl s)
    have hdisjF : (F : Set S).PairwiseDisjoint (fun s ↦ BOf s ∩ stageY D β) := by
      intro s₁ hs₁ s₂ hs₂ hne
      change Disjoint (BOf s₁ ∩ stageY D β) (BOf s₂ ∩ stageY D β)
      rw [disjoint_left]
      intro x ⟨hxB₁, hxY⟩ ⟨hxB₂, _⟩
      let z : XSet D := ⟨truncate β x, truncate_mem_XSet D hxY⟩
      have hz1 : z ∈ s₁.val := hBsub s₁ (((hBβ s₁ hs₁).2 (agree_truncate β x)).2 hxB₁)
      have hz2 : z ∈ s₂.val := hBsub s₂ (((hBβ s₂ hs₂).2 (agree_truncate β x)).2 hxB₂)
      exact disjoint_left.1 (hSdisj s₁.property s₂.property (fun h ↦ hne (Subtype.ext h))) hz1 hz2
    -- Disjointify `BOf s` on `Ambient` using `stageY D β`: for distinct `s₁, s₂ ∈ F`,
    -- `BOf s₁ ∩ BOf s₂` is disjoint from `stageY D β`, hence has `stageNu D β = 0`.
    have hpair_zero : ∀ s₁ ∈ F, ∀ s₂ ∈ F, s₁ ≠ s₂ → stageNu D β (BOf s₁ ∩ BOf s₂) = 0 := by
      intro s₁ hs₁ s₂ hs₂ hne
      apply le_antisymm _ ((stageInv_all D β).nu_content.nonneg _
        (isClopenBelow_inter (hBβ s₁ hs₁) (hBβ s₂ hs₂)))
      by_contra hlt
      push Not at hlt
      obtain ⟨x, ⟨hx1, hx2⟩, hxY⟩ :=
        ((stageInv_all D β).nu_content.support _
          (isClopenBelow_inter (hBβ s₁ hs₁) (hBβ s₂ hs₂))).1 hlt
      exact disjoint_left.1 (hdisjF hs₁ hs₂ hne) ⟨hx1, hxY⟩ ⟨hx2, hxY⟩
    have hsum_le : ∀ G : Finset S, G ⊆ F →
        ∑ s ∈ G, stageNu D β (BOf s) = stageNu D β (⋃ s ∈ G, BOf s) := by
      intro G hGF
      induction G using Finset.induction_on with
      | empty => simp only [Finset.sum_empty, Finset.notMem_empty, iUnion_of_empty, iUnion_empty,
          (stageInv_all D β).nu_content.empty]
      | insert a t hat ih =>
        have haF : a ∈ F := hGF (Finset.mem_insert_self a t)
        have htF : t ⊆ F := fun s hs ↦ hGF (Finset.mem_insert_of_mem hs)
        rw [Finset.sum_insert hat, ih htF, Finset.set_biUnion_insert]
        let U := ⋃ s ∈ t, BOf s
        have hU : IsClopenBelow β U := isClopenBelow_biUnion_finset t fun s hs ↦ hBβ s (htF hs)
        have hEq : BOf a ∪ U = BOf a ∪ (U \ BOf a) := by
          ext x; by_cases hx : x ∈ BOf a <;> simp [hx]
        have hinter_zero : stageNu D β (BOf a ∩ U) = 0 := by
          apply le_antisymm _ ((stageInv_all D β).nu_content.nonneg _
            (isClopenBelow_inter (hBβ a haF) hU))
          have hsub : BOf a ∩ U = ⋃ s ∈ t, (BOf a ∩ BOf s) := by
            ext x; simp [U]
          rw [hsub]
          calc stageNu D β (⋃ s ∈ t, BOf a ∩ BOf s)
              ≤ ∑ s ∈ t, stageNu D β (BOf a ∩ BOf s) :=
                (stageInv_all D β).nu_content.biUnion_finset_le t fun s hs ↦
                  isClopenBelow_inter (hBβ a haF) (hBβ s (htF hs))
            _ = 0 := Finset.sum_eq_zero fun s hs ↦
                hpair_zero a haF s (htF hs) (fun h ↦ hat (h ▸ hs))
        have hUeq : stageNu D β U = stageNu D β (BOf a ∩ U) + stageNu D β (U \ BOf a) := by
          have hspl : (BOf a ∩ U) ∪ (U \ BOf a) = U := by
            ext x; by_cases hx : x ∈ BOf a <;> simp [hx]
          rw [← (stageInv_all D β).nu_content.add_disjoint _ _
            (isClopenBelow_inter (hBβ a haF) hU) (isClopenBelow_sdiff hU (hBβ a haF))
            (disjoint_sdiff_self_right.mono_left inter_subset_left), hspl]
        rw [hEq, (stageInv_all D β).nu_content.add_disjoint _ _ (hBβ a haF)
          (isClopenBelow_sdiff hU (hBβ a haF)) disjoint_sdiff_self_right]
        linarith
    have htot_le : ∑ s ∈ F, stageNu D β (BOf s) ≤ 1 := by
      rw [hsum_le F Subset.rfl]
      exact (stageInv_all D β).nu_content.le_one
        (isClopenBelow_biUnion_finset F fun s hs ↦ hBβ s hs)
    have htot_ge : ((n + 2 : ℕ) : ℝ) * (1 / ((n : ℝ) + 1)) ≤ ∑ s ∈ F, stageNu D β (BOf s) := by
      calc ((n + 2 : ℕ) : ℝ) * (1 / ((n : ℝ) + 1))
          = (F.card : ℝ) * (1 / ((n : ℝ) + 1)) := by rw [hFcard]
        _ = ∑ _ ∈ F, (1 / ((n : ℝ) + 1)) := by simp only [one_div, Finset.sum_const, nsmul_eq_mul]
        _ ≤ ∑ s ∈ F, stageNu D (αOf s) (BOf s) := Finset.sum_le_sum fun s hs ↦ hFsub hs
        _ = ∑ s ∈ F, stageNu D β (BOf s) := Finset.sum_congr rfl fun s hs ↦
            ((stageInv_all D β).nu_extends (αOf s) (Finset.le_sup (f := αOf) hs)
              (BOf s) (hBcl s)).symm
    have hgt : (1 : ℝ) < ((n + 2 : ℕ) : ℝ) * (1 / ((n : ℝ) + 1)) := by
      have hposn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
      rw [mul_one_div, lt_div_iff₀ hposn]
      push_cast
      linarith
    linarith
  have hcov : (Set.univ : Set S) ⊆ ⋃ n : ℕ, Level n := by
    intro s _
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (hpos s)
    exact mem_iUnion.2 ⟨n, hn.le⟩
  have hScnt : (Set.univ : Set S).Countable :=
    (Set.countable_iUnion fun n ↦ (hLevel_fin n).countable).mono hcov
  have : Countable S := countable_univ_iff.1 hScnt
  exact Set.countable_coe_iff.1 this

/-- Finite additivity of `IsContentBelow` over a `Finset` of pairwise disjoint clopen sets. -/
private theorem isContentBelow_sum_biUnion {α : OmegaOne} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) {ι : Type*} (t : Finset ι) {f : ι → Set Ambient}
    (hf : ∀ i ∈ t, IsClopenBelow α (f i))
    (hdisj : (t : Set ι).PairwiseDisjoint f) :
    ν (⋃ i ∈ t, f i) = ∑ i ∈ t, ν (f i) := by
  classical
  induction t using Finset.induction_on with
  | empty => simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, hν.empty,
      Finset.sum_empty]
  | insert a s has ih =>
    rw [Finset.sum_insert has, Finset.set_biUnion_insert]
    have hdisj' : Disjoint (f a) (⋃ i ∈ s, f i) := by
      rw [disjoint_iUnion₂_right]
      intro i hi
      exact hdisj (Finset.mem_insert_self a s) (Finset.mem_insert_of_mem hi)
        (fun h ↦ has (h ▸ hi))
    have hcl_s : IsClopenBelow α (⋃ i ∈ s, f i) :=
      isClopenBelow_biUnion_finset s fun i hi ↦ hf i (Finset.mem_insert_of_mem hi)
    rw [hν.add_disjoint _ _ (hf a (Finset.mem_insert_self a s)) hcl_s hdisj',
      ih (fun i hi ↦ hf i (Finset.mem_insert_of_mem hi))
        (hdisj.subset fun i hi ↦ Finset.mem_insert_of_mem hi)]

/-- Finite intersection of clopen sets below `β` is clopen below `β`. -/
private theorem isClopenBelow_biInter_finset {β : OmegaOne} {ι : Type*} (t : Finset ι)
    {f : ι → Set Ambient} (hf : ∀ i ∈ t, IsClopenBelow β (f i)) :
    IsClopenBelow β (⋂ i ∈ t, f i) := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, iInter_of_empty, iInter_univ]
    exact ⟨isClopen_univ, fun _ _ _ ↦ Iff.rfl⟩
  | insert a s has ih =>
    rw [Finset.set_biInter_insert]
    exact isClopenBelow_inter (hf a (Finset.mem_insert_self a s))
      (ih fun i hi ↦ hf i (Finset.mem_insert_of_mem hi))

/-- Given a probability clopen content `ν` on `Y` below `β` and a finite family of `k`-boxes
`B : ι → Fin k → Set Ambient` whose intersections with `Y^k` are pairwise disjoint, the sum of
their product contents is at most `1`. -/
private theorem sum_prod_content_le_one {β : OmegaOne} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow β Y ν) {ι : Type*} [Fintype ι] (k : ℕ)
    (B : ι → Fin k → Set Ambient) (hB : ∀ s i, IsClopenBelow β (B s i))
    (hdisj : ∀ s₁ s₂ : ι, s₁ ≠ s₂ → ∀ x : Fin k → Ambient,
      (∀ i, x i ∈ Y) → (∀ i, x i ∈ B s₁ i) → ¬∀ i, x i ∈ B s₂ i) :
    ∑ s : ι, ∏ i : Fin k, ν (B s i) ≤ 1 := by
  classical
  let atom : (ι × Fin k → Bool) → Set Ambient := fun σ ↦
    ⋂ p : ι × Fin k, if σ p then B p.1 p.2 else (B p.1 p.2)ᶜ
  have hatom_cl : ∀ σ, IsClopenBelow β (atom σ) := fun σ ↦ by
    have hEq : atom σ = ⋂ p ∈ (Finset.univ : Finset (ι × Fin k)),
        if σ p then B p.1 p.2 else (B p.1 p.2)ᶜ := by
      ext x; simp only [mem_iInter, Prod.forall, Finset.mem_univ, iInter_true, atom]
    rw [hEq]
    refine isClopenBelow_biInter_finset Finset.univ fun p _ ↦ ?_
    cases σ p
    · exact isClopenBelow_compl (hB p.1 p.2)
    · exact hB p.1 p.2
  have hatom_disj : (Set.univ : Set (ι × Fin k → Bool)).PairwiseDisjoint atom := by
    intro σ₁ _ σ₂ _ hne
    change Disjoint (atom σ₁) (atom σ₂)
    rw [disjoint_left]
    intro x hx1 hx2
    have hex : ∃ p, σ₁ p ≠ σ₂ p := by
      by_contra hall; push Not at hall; exact hne (funext hall)
    obtain ⟨p, hp⟩ := hex
    have h1 := mem_iInter.1 hx1 p
    have h2 := mem_iInter.1 hx2 p
    cases hσ1 : σ₁ p <;> cases hσ2 : σ₂ p <;>
      simp only [hσ1, hσ2, Bool.false_eq_true, ↓reduceIte, ne_eq, not_true_eq_false] at hp h1 h2
    · exact h1 h2
    · exact h2 h1
  have hsum_atoms : ∑ σ : ι × Fin k → Bool, ν (atom σ) = 1 := by
    have huniv : (⋃ σ ∈ (Finset.univ : Finset (ι × Fin k → Bool)), atom σ) = Set.univ := by
      ext x
      simp only [Finset.mem_univ, iUnion_true, mem_iUnion, mem_univ, iff_true]
      refine ⟨fun p ↦ decide (x ∈ B p.1 p.2), mem_iInter.2 fun p ↦ ?_⟩
      by_cases hx : x ∈ B p.1 p.2 <;> simp [hx]
    rw [← isContentBelow_sum_biUnion hν Finset.univ (fun σ _ ↦ hatom_cl σ)
      (by simpa only [Finset.coe_univ] using hatom_disj), huniv, hν.univ]
  have hB_eq_sum : ∀ (s : ι) (i : Fin k),
      ν (B s i) = ∑ σ : ι × Fin k → Bool, if σ (s, i) = true then ν (atom σ) else 0 := by
    intro s i
    have hBeq : B s i = ⋃ σ ∈ Finset.univ.filter (fun σ : ι × Fin k → Bool ↦ σ (s, i) = true),
        atom σ := by
      ext x
      simp only [mem_iUnion, Finset.mem_filter, Finset.mem_univ, true_and]
      constructor
      · intro hx
        refine ⟨fun q ↦ decide (x ∈ B q.1 q.2), by simp [hx], mem_iInter.2 fun q ↦ ?_⟩
        by_cases hq : x ∈ B q.1 q.2 <;> simp [hq]
      · rintro ⟨σ, hσp, hxσ⟩
        simpa only [hσp, ↓reduceIte] using mem_iInter.1 hxσ (s, i)
    rw [hBeq, isContentBelow_sum_biUnion hν _ (fun σ _ ↦ hatom_cl σ)
      (hatom_disj.subset (subset_univ _)), Finset.sum_filter]
  let wt : (Fin k → (ι × Fin k → Bool)) → ℝ := fun τ ↦ ∏ i : Fin k, ν (atom (τ i))
  have hwt_nonneg : ∀ τ, 0 ≤ wt τ := fun τ ↦
    Finset.prod_nonneg fun i _ ↦ hν.nonneg _ (hatom_cl (τ i))
  have hprod_eq : ∀ s : ι,
      (∏ i : Fin k, ν (B s i)) =
        ∑ τ : Fin k → (ι × Fin k → Bool), if ∀ i : Fin k, τ i (s, i) = true then wt τ else 0 := by
    intro s
    calc ∏ i : Fin k, ν (B s i)
        = ∏ i : Fin k, ∑ σ : ι × Fin k → Bool, if σ (s, i) = true then ν (atom σ) else 0 :=
            Finset.prod_congr rfl fun i _ ↦ hB_eq_sum s i
      _ = ∑ τ : Fin k → (ι × Fin k → Bool),
            ∏ i : Fin k, if τ i (s, i) = true then ν (atom (τ i)) else 0 :=
            Fintype.prod_sum (fun (i : Fin k) (σ : ι × Fin k → Bool) ↦
              if σ (s, i) = true then ν (atom σ) else 0)
      _ = ∑ τ : Fin k → (ι × Fin k → Bool),
            if ∀ i : Fin k, τ i (s, i) = true then wt τ else 0 :=
            Finset.sum_congr rfl fun τ _ ↦ by
              by_cases hall : ∀ i : Fin k, τ i (s, i) = true
              · simp only [hall, ↓reduceIte, implies_true, wt]
              · simp only [hall, ↓reduceIte]
                push Not at hall
                obtain ⟨i₀, hi₀⟩ := hall
                exact Finset.prod_eq_zero (Finset.mem_univ i₀) (by simp [hi₀])
  have hdisj_wt : ∀ s₁ s₂ : ι, s₁ ≠ s₂ → ∀ τ : Fin k → (ι × Fin k → Bool),
      (∀ i, τ i (s₁, i) = true) → (∀ i, τ i (s₂, i) = true) → wt τ = 0 := by
    intro s₁ s₂ hne τ h1 h2
    by_contra hnz
    have hpos_τ : 0 < wt τ := lt_of_le_of_ne (hwt_nonneg τ) (Ne.symm hnz)
    have hpos_i : ∀ i : Fin k, 0 < ν (atom (τ i)) := fun i ↦ by
      by_contra hle; push Not at hle
      have h0 : ν (atom (τ i)) = 0 := le_antisymm hle (hν.nonneg _ (hatom_cl (τ i)))
      have : wt τ = 0 := Finset.prod_eq_zero (Finset.mem_univ i) h0
      linarith
    have hpt : ∀ i : Fin k, ∃ x ∈ atom (τ i), x ∈ Y := fun i ↦
      (hν.support _ (hatom_cl (τ i))).1 (hpos_i i)
    choose x hxA hxY using hpt
    refine hdisj s₁ s₂ hne x hxY (fun i ↦ ?_) (fun i ↦ ?_)
    · simpa only [h1 i, ↓reduceIte] using mem_iInter.1 (hxA i) (s₁, i)
    · simpa only [h2 i, ↓reduceIte] using mem_iInter.1 (hxA i) (s₂, i)
  have hsum_all : ∑ τ : Fin k → (ι × Fin k → Bool), wt τ = 1 := by
    have h1 : (∏ _ : Fin k, ∑ σ : ι × Fin k → Bool, ν (atom σ)) =
        ∑ τ : Fin k → (ι × Fin k → Bool), wt τ := by
      simpa [wt] using (Fintype.prod_sum (fun (_ : Fin k) (σ : ι × Fin k → Bool) ↦ ν (atom σ)))
    rw [← h1]
    simp only [hsum_atoms, Finset.prod_const_one]
  calc ∑ s : ι, ∏ i : Fin k, ν (B s i)
      = ∑ s : ι, ∑ τ : Fin k → (ι × Fin k → Bool),
          if ∀ i : Fin k, τ i (s, i) = true then wt τ else 0 :=
          Finset.sum_congr rfl fun s _ ↦ hprod_eq s
    _ = ∑ τ : Fin k → (ι × Fin k → Bool), ∑ s : ι,
          if ∀ i : Fin k, τ i (s, i) = true then wt τ else 0 := Finset.sum_comm
    _ ≤ ∑ τ : Fin k → (ι × Fin k → Bool), wt τ := Finset.sum_le_sum fun τ _ ↦ by
        by_cases h0 : wt τ = 0
        · rw [h0]; simp only [ite_self, Finset.sum_const_zero, Std.le_refl]
        · by_cases hex : ∃ s : ι, ∀ i : Fin k, τ i (s, i) = true
          · obtain ⟨s₀, hτ₀⟩ := hex
            rw [Finset.sum_eq_single s₀]
            · simp only [hτ₀, implies_true, ↓reduceIte, Std.le_refl]
            · intro s _ hne
              split_ifs with hτ
              · exact hdisj_wt s s₀ hne τ hτ hτ₀
              · rfl
            · intro h; exact False.elim (h (Finset.mem_univ s₀))
          · have hzero : ∀ s : ι, (if ∀ i : Fin k, τ i (s, i) = true then wt τ else 0) = 0 :=
              fun s ↦ by simp [show ¬∀ i, τ i (s, i) = true from fun h ↦ hex ⟨s, h⟩]
            rw [Finset.sum_eq_zero fun s _ ↦ hzero s]
            exact hwt_nonneg τ
    _ = 1 := hsum_all

/-- Every finite power `Fin k → XSet D` satisfies the countable chain condition via the product
of the stage clopen contents `stageNu D β` on finite atom partitions. -/
private theorem ccc_fin_pi_XSet (D : KunenData) (k : ℕ) :
    ∀ S : Set (Set (Fin k → XSet D)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  classical
  intro S hSo hSdisj
  have hpick : ∀ s : S, ∃ (α : Fin k → OmegaOne) (B : Fin k → Set Ambient),
      (∀ i, IsClopenBelow (α i) (B i)) ∧
      (∀ i, (B i ∩ XSet D).Nonempty) ∧
      {z : Fin k → XSet D | ∀ i, (z i).val ∈ B i} ⊆ s.val := by
    intro s
    obtain ⟨z₀, hz₀⟩ := (hSo s.val s.property).2
    have hnhd : s.val ∈ 𝓝 z₀ := (hSo s.val s.property).1.mem_nhds hz₀
    rw [nhds_pi, Filter.mem_pi'] at hnhd
    rcases hnhd with ⟨_, t, ht, htsub⟩
    have hcoord : ∀ i : Fin k, ∃ (α : OmegaOne) (B : Set Ambient),
        IsClopenBelow α B ∧ (z₀ i).val ∈ B ∧ Subtype.val ⁻¹' B ⊆ t i := by
      intro i
      obtain ⟨U, hUt, hUo, hzU⟩ := mem_nhds_iff.1 (ht i)
      obtain ⟨α, B, hBcl, hzB, hBU⟩ := exists_clopenBelow_mem_open D hUo hzU
      exact ⟨α, B, hBcl, hzB, hBU.trans hUt⟩
    choose α B hBcl hzB hBt using hcoord
    refine ⟨α, B, hBcl, fun i ↦ ⟨(z₀ i).val, hzB i, (z₀ i).property⟩, fun z hz ↦ ?_⟩
    exact htsub fun i _ ↦ hBt i (hz i)
  choose αOf BOf hBcl hBne hBsub using hpick
  have hpos_i : ∀ (s : S) (i : Fin k), 0 < stageNu D (αOf s i) (BOf s i) := fun s i ↦ by
    obtain ⟨x, hxB, hxX⟩ := hBne s i
    exact ((stageInv_all D (αOf s i)).nu_content.support (BOf s i) (hBcl s i)).2
      ⟨x, hxB, mem_iInter.1 hxX (αOf s i)⟩
  have hpos : ∀ s : S, 0 < ∏ i : Fin k, stageNu D (αOf s i) (BOf s i) := fun s ↦
    Finset.prod_pos fun i _ ↦ hpos_i s i
  let Level : ℕ → Set S := fun n ↦
    {s : S | (1 / ((n : ℝ) + 1)) ≤ ∏ i : Fin k, stageNu D (αOf s i) (BOf s i)}
  have hLevel_fin : ∀ n : ℕ, (Level n).Finite := by
    intro n
    by_contra hinf
    obtain ⟨F, hFsub, hFcard⟩ :=
      Set.Infinite.exists_subset_card_eq (Set.not_finite.1 hinf) (n + 2)
    let β : OmegaOne := F.sup fun s ↦ Finset.univ.sup (αOf s)
    have hle_β : ∀ s ∈ F, ∀ i : Fin k, αOf s i ≤ β := fun s hs i ↦
      (Finset.le_sup (f := αOf s) (Finset.mem_univ i)).trans
        (Finset.le_sup (f := fun s ↦ Finset.univ.sup (αOf s)) hs)
    have hBβ : ∀ s ∈ F, ∀ i : Fin k, IsClopenBelow β (BOf s i) := fun s hs i ↦
      isClopenBelow_mono (hle_β s hs i) (hBcl s i)
    have htot_le : ∑ s ∈ F, ∏ i : Fin k, stageNu D β (BOf s i) ≤ 1 := by
      have h1 := sum_prod_content_le_one (stageInv_all D β).nu_content (ι := ↥F) k
        (fun s i ↦ BOf s.val i) (fun s i ↦ hBβ s.val s.property i) fun s₁ s₂ hne x hxY hx1 hx2 ↦ by
          let z : Fin k → XSet D := fun i ↦ ⟨truncate β (x i), truncate_mem_XSet D (hxY i)⟩
          have hz1 : z ∈ s₁.val.val := hBsub s₁.val fun i ↦
            ((hBβ s₁.val s₁.property i).2 (agree_truncate β (x i))).2 (hx1 i)
          have hz2 : z ∈ s₂.val.val := hBsub s₂.val fun i ↦
            ((hBβ s₂.val s₂.property i).2 (agree_truncate β (x i))).2 (hx2 i)
          exact disjoint_left.1 (hSdisj s₁.val.property s₂.val.property
            (fun h ↦ hne (Subtype.ext (Subtype.ext h)))) hz1 hz2
      rw [← Finset.sum_coe_sort F (fun s ↦ ∏ i : Fin k, stageNu D β (BOf s i))]
      exact h1
    have htot_ge : ((n + 2 : ℕ) : ℝ) * (1 / ((n : ℝ) + 1)) ≤
        ∑ s ∈ F, ∏ i : Fin k, stageNu D β (BOf s i) := by
      calc ((n + 2 : ℕ) : ℝ) * (1 / ((n : ℝ) + 1))
          = (F.card : ℝ) * (1 / ((n : ℝ) + 1)) := by rw [hFcard]
        _ = ∑ _ ∈ F, (1 / ((n : ℝ) + 1)) := by simp only [one_div, Finset.sum_const, nsmul_eq_mul]
        _ ≤ ∑ s ∈ F, ∏ i : Fin k, stageNu D (αOf s i) (BOf s i) :=
            Finset.sum_le_sum fun s hs ↦ hFsub hs
        _ = ∑ s ∈ F, ∏ i : Fin k, stageNu D β (BOf s i) :=
            Finset.sum_congr rfl fun s hs ↦ Finset.prod_congr rfl fun i _ ↦
              ((stageInv_all D β).nu_extends (αOf s i) (hle_β s hs i) (BOf s i) (hBcl s i)).symm
    have hgt : (1 : ℝ) < ((n + 2 : ℕ) : ℝ) * (1 / ((n : ℝ) + 1)) := by
      have hposn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
      rw [mul_one_div, lt_div_iff₀ hposn]
      push_cast
      linarith
    linarith
  have hcov : (Set.univ : Set S) ⊆ ⋃ n : ℕ, Level n := by
    intro s _
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (hpos s)
    exact mem_iUnion.2 ⟨n, hn.le⟩
  have hScnt : (Set.univ : Set S).Countable :=
    (Set.countable_iUnion fun n ↦ (hLevel_fin n).countable).mono hcov
  have : Countable S := countable_univ_iff.1 hScnt
  exact Set.countable_coe_iff.1 this

/-- **Kunen's Claim 1:** every nowhere dense subset of `XSet D` is second countable (indeed, its
closure lies in a closed set on which every coordinate above some `β < ω₁` is `false`, so it embeds
into the second-countable compact product `Cantor × (Iio β → Bool)`). -/
private theorem secondCountable_of_nowhereDense (D : KunenData) {A : Set (XSet D)}
    (hnd : interior (closure A) = ∅) : SecondCountableTopology A := by
  classical
  -- Step 1: Zorn's lemma gives a maximal pairwise disjoint family `𝒰` of nonempty open sets
  -- disjoint from `closure A`, each of the form `Subtype.val ⁻¹' B` for `IsClopenBelow α B`.
  let Good : Set (Set (XSet D)) :=
    {U : Set (XSet D) | U.Nonempty ∧ Disjoint U (closure A) ∧
      ∃ (α : OmegaOne) (B : Set Ambient), IsClopenBelow α B ∧ U = Subtype.val ⁻¹' B}
  obtain ⟨𝒰, ⟨h𝒰G, h𝒰disj⟩, h𝒰max⟩ :=
    zorn_subset {M : Set (Set (XSet D)) | M ⊆ Good ∧ M.PairwiseDisjoint id}
      fun c hc hchain ↦ by
        refine ⟨⋃₀ c, ⟨sUnion_subset fun M hMc ↦ (hc hMc).1, ?_⟩,
          fun M hMc ↦ subset_sUnion_of_mem hMc⟩
        intro U₁ hU₁ U₂ hU₂ hne
        rcases mem_sUnion.1 hU₁ with ⟨M₁, hM₁, h1⟩
        rcases mem_sUnion.1 hU₂ with ⟨M₂, hM₂, h2⟩
        rcases hchain.total hM₁ hM₂ with h | h
        · exact (hc hM₂).2 (h h1) h2 hne
        · exact (hc hM₁).2 h1 (h h2) hne
  have h𝒰open : ∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty := by
    intro U hU
    obtain ⟨hne, _, α, B, hB, rfl⟩ := h𝒰G hU
    exact ⟨hB.1.isOpen.preimage continuous_subtypeVal, hne⟩
  have h𝒰cnt : 𝒰.Countable := ccc_XSet D 𝒰 h𝒰open h𝒰disj
  -- Step 2: `⋃₀ 𝒰` is dense in `XSet D`.
  have h𝒰dense : Dense (⋃₀ 𝒰) := by
    rw [dense_iff_inter_open]
    intro O hOo hOne
    have hOdiff_ne : (O \ closure A).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
      obtain ⟨x, hxO⟩ := hOne
      have hxin : x ∈ interior (closure A) :=
        mem_interior.2 ⟨O, hemp, hOo, hxO⟩
      rw [hnd] at hxin
      exact hxin
    obtain ⟨α, B, hB, ⟨x, hxB, hxX⟩, hBsub⟩ :=
      exists_clopenBelow_subset_open D (hOo.sdiff isClosed_closure) hOdiff_ne
    let V : Set (XSet D) := Subtype.val ⁻¹' B
    have hVG : V ∈ Good :=
      ⟨⟨⟨x, hxX⟩, hxB⟩, disjoint_left.2 fun z hzV hzcl ↦ (hBsub hzV).2 hzcl, α, B, hB, rfl⟩
    by_contra hdisj
    rw [not_nonempty_iff_eq_empty] at hdisj
    have hVdisj : ∀ U ∈ 𝒰, Disjoint V U := fun U hU ↦ by
      rw [disjoint_left]
      intro z hzV hzU
      have hzO : z ∈ O := (hBsub hzV).1
      have hmem : z ∈ O ∩ ⋃₀ 𝒰 := ⟨hzO, mem_sUnion.2 ⟨U, hU, hzU⟩⟩
      rw [hdisj] at hmem
      exact hmem
    have hM' : insert V 𝒰 ⊆ Good ∧ (insert V 𝒰).PairwiseDisjoint id := by
      refine ⟨insert_subset hVG h𝒰G, ?_⟩
      rw [pairwiseDisjoint_insert]
      exact ⟨h𝒰disj, fun U hU _ ↦ hVdisj U hU⟩
    have hVmem : V ∈ 𝒰 := (h𝒰max hM' (subset_insert V 𝒰)) (mem_insert V 𝒰)
    have hmem : (⟨x, hxX⟩ : XSet D) ∈ O ∩ ⋃₀ 𝒰 :=
      ⟨(hBsub hxB).1, mem_sUnion.2 ⟨V, hVmem, hxB⟩⟩
    rw [hdisj] at hmem
    exact hmem
  -- Step 3: Collect the stages of all `U ∈ 𝒰` below a single stage `α < ω₁`.
  have hpick : ∀ U : 𝒰, ∃ (α : OmegaOne) (B : Set Ambient),
      IsClopenBelow α B ∧ U.val = Subtype.val ⁻¹' B := fun U ↦ (h𝒰G U.property).2.2
  choose αU BU hBUcl hBUeq using hpick
  have : Countable 𝒰 := h𝒰cnt.to_subtype
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (countable_range αU)
  let W : Set Ambient := ⋃ U : 𝒰, BU U
  have hWo : IsOpen W := isOpen_iUnion fun U ↦ (hBUcl U).1.isOpen
  have hWsat : SatBelow α W :=
    satBelow_iUnion fun U ↦ satBelow_mono (hα ⟨U, rfl⟩) (hBUcl U).2
  let F : Set Ambient := Wᶜ
  have hFc : IsClosed F := hWo.isClosed_compl
  have hFsat : SatBelow α F := satBelow_compl hWsat
  -- Step 4: Find a stage `β > α` where `F` is scheduled, and show `outerMeasure β ν_β F = 0`.
  obtain ⟨β, hβgt, hβeq⟩ := exists_stage_schedClosed_eq D hFc hFsat α
  have hnull : outerMeasure β (stageNu D β) (schedClosed D β) = 0 := by
    apply le_antisymm _ (outerMeasure_nonneg (stageInv_all D β).nu_content _)
    by_contra hpos
    push Not at hpos
    obtain ⟨y, hyC⟩ := (stageInv_all D β).C_nonempty_of_pos hpos
    let z0 : Ambient := (y.1, Function.update y.2 β true)
    have hz0y : Agree β z0 y := ⟨rfl, fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _⟩
    have hz0Y : z0 ∈ stageY D (Order.succ β) := by
      rw [stageY_succ]
      exact Or.inr ⟨((stageInv_all D β).C_sat hz0y).2 hyC, Function.update_self β true y.2⟩
    let z : XSet D := ⟨truncate (Order.succ β) z0, truncate_mem_XSet D hz0Y⟩
    have hzβ : z.val.2 β = true := by simp only [truncate, lt_succ_iff, Bool.ite_false_right,
        Std.le_refl, decide_true, update_self, Bool.and_self, z, z0]
    let G : Set (XSet D) := {x : XSet D | x.val.2 β = true}
    have hGo : IsOpen G := by
      change IsOpen ((fun x : XSet D ↦ x.val.2 β) ⁻¹' {true})
      exact (isOpen_discrete ({true} : Set Bool)).preimage
        (((continuous_apply β).comp continuous_snd).comp continuous_subtypeVal)
    obtain ⟨w, hwG, hwU⟩ := h𝒰dense.inter_open_nonempty G hGo ⟨z, hzβ⟩
    -- Since `w ∈ XSet D` and `w.val.2 β = true`, `w.val ∈ stageC D β ⊆ F = Wᶜ`.
    have hwsucc : w.val ∈ stageY D (Order.succ β) := mem_iInter.1 w.property (Order.succ β)
    rw [stageY_succ] at hwsucc
    have hwC : w.val ∈ stageC D β := by
      rcases hwsucc with ⟨_, hf⟩ | ⟨hc, _⟩
      · exact False.elim (Bool.false_ne_true (hf.symm.trans hwG))
      · exact hc
    have hwF : w.val ∈ F := hβeq ▸ ((stageInv_all D β).C_sub hwC).1.2
    -- Yet `w ∈ ⋃₀ 𝒰` implies `w.val ∈ W`, contradiction!
    rcases mem_sUnion.1 hwU with ⟨U, hU, hwUm⟩
    have hwUm' : w ∈ (⟨U, hU⟩ : 𝒰).val := hwUm
    rw [hBUeq ⟨U, hU⟩] at hwUm'
    exact hwF (mem_iUnion.2 ⟨⟨U, hU⟩, hwUm'⟩)
  -- Step 5: Every point of `A` lies in `F`, hence has coordinate `false` at all `γ ≥ β`.
  have hAF : ∀ a : A, a.val.val ∈ F := by
    intro a haW
    rcases mem_iUnion.1 haW with ⟨U, haBU⟩
    have haU : a.val ∈ U.val := by rw [hBUeq U]; exact haBU
    exact disjoint_left.1 (h𝒰G U.property).2.1 haU (subset_closure a.property)
  -- Therefore the continuous map `f : A → Cantor × (Iio β → Bool)` is an embedding of `A`
  -- (we embed `closure A`, which is compact, hence `f` on `closure A` is a closed embedding!).
  have : CompactSpace (XSet D) := isCompact_iff_compactSpace.1 (isClosed_XSet D).isCompact
  let E : Set (XSet D) := Subtype.val ⁻¹' F
  have hEc : IsClosed E := hFc.preimage continuous_subtypeVal
  have : CompactSpace E := isCompact_iff_compactSpace.1 hEc.isCompact
  let π : E → Cantor × (Iio β → Bool) := fun e ↦ (e.val.val.1, fun ξ ↦ e.val.val.2 ξ.val)
  have hπ_cont : Continuous π :=
    (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal)).prodMk
      (continuous_pi fun ξ ↦
        ((continuous_apply ξ.val).comp continuous_snd).comp
          (continuous_subtypeVal.comp continuous_subtypeVal))
  have hπ_inj : Injective π := by
    intro e₁ e₂ hEq
    apply Subtype.ext; apply Subtype.ext; apply Prod.ext
    · exact congrArg (fun p : Cantor × (Iio β → Bool) ↦ p.1) hEq
    · funext γ
      by_cases hγ : γ < β
      · exact congrFun (congrArg (fun p : Cantor × (Iio β → Bool) ↦ p.2) hEq) ⟨γ, hγ⟩
      · have h1 := coord_eq_false_of_null D hnull e₁.val.property
          (hβeq.symm ▸ e₁.property) (not_lt.1 hγ)
        have h2 := coord_eq_false_of_null D hnull e₂.val.property
          (hβeq.symm ▸ e₂.property) (not_lt.1 hγ)
        exact h1.trans h2.symm
  have hπ_emb : IsEmbedding π := (hπ_cont.isClosedEmbedding hπ_inj).isEmbedding
  have : Countable (Iio β) := (OmegaOne.countable_Iio β).to_subtype
  have : SecondCountableTopology E := hπ_emb.secondCountableTopology
  let incl : A → E := fun a ↦ ⟨a.val, hAF a⟩
  have hincl_emb : IsEmbedding incl := by
    have hcomp : (Subtype.val ∘ incl : A → XSet D) = Subtype.val := rfl
    exact IsEmbedding.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
      (hcomp ▸ IsEmbedding.subtypeVal)
  exact hincl_emb.secondCountableTopology

/-- **Kunen's Claim 3:** `XSet D` is hereditarily Lindelöf. -/
private theorem hereditarilyLindelofSpace_XSet (D : KunenData) :
    HereditarilyLindelofSpace (XSet D) := by
  classical
  refine HereditarilyLindelofSpace.of_forall_isOpen fun W hWo ↦ ?_
  rw [isLindelof_iff_countable_subcover]
  intro ι U hUo hWcov
  let Good : Set (Set (XSet D)) :=
    {V : Set (XSet D) | IsOpen V ∧ V.Nonempty ∧ V ⊆ W ∧ ∃ i : ι, V ⊆ U i}
  obtain ⟨𝒱₀, ⟨h𝒱G, h𝒱disj⟩, h𝒱max⟩ :=
    zorn_subset {M : Set (Set (XSet D)) | M ⊆ Good ∧ M.PairwiseDisjoint id}
      fun c hc hchain ↦ by
        refine ⟨⋃₀ c, ⟨sUnion_subset fun M hMc ↦ (hc hMc).1, ?_⟩,
          fun M hMc ↦ subset_sUnion_of_mem hMc⟩
        intro V₁ hV₁ V₂ hV₂ hne
        rcases mem_sUnion.1 hV₁ with ⟨M₁, hM₁, h1⟩
        rcases mem_sUnion.1 hV₂ with ⟨M₂, hM₂, h2⟩
        rcases hchain.total hM₁ hM₂ with h | h
        · exact (hc hM₂).2 (h h1) h2 hne
        · exact (hc hM₁).2 h1 (h h2) hne
  have h𝒱cnt : 𝒱₀.Countable :=
    ccc_XSet D 𝒱₀ (fun V hV ↦ ⟨(h𝒱G hV).1, (h𝒱G hV).2.1⟩) h𝒱disj
  choose iOf hiOf using fun V : 𝒱₀ ↦ (h𝒱G V.property).2.2.2
  let I₀ : Set ι := range iOf
  have : Countable 𝒱₀ := h𝒱cnt.to_subtype
  have hI₀cnt : I₀.Countable := countable_range iOf
  -- The remainder `A := W \ ⋃₀ 𝒱₀` is nowhere dense in `XSet D`.
  let A : Set (XSet D) := W \ ⋃₀ 𝒱₀
  have hAnd : interior (closure A) = ∅ := by
    by_contra hne
    obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.1 hne
    let O := interior (closure A)
    have hOo : IsOpen O := isOpen_interior
    have hxcl : x ∈ closure A := interior_subset hx
    obtain ⟨a, haO, haA⟩ := mem_closure_iff.1 hxcl O hOo hx
    have hOW_ne : (O ∩ W).Nonempty := ⟨a, haO, haA.1⟩
    obtain ⟨i, hai⟩ := mem_iUnion.1 (hWcov haA.1)
    let V : Set (XSet D) := O ∩ W ∩ U i
    have hVG : V ∈ Good :=
      ⟨(hOo.inter hWo).inter (hUo i), ⟨a, ⟨haO, haA.1⟩, hai⟩,
        inter_subset_left.trans inter_subset_right, i, inter_subset_right⟩
    have hVdisj : ∀ V' ∈ 𝒱₀, Disjoint V V' := fun V' hV' ↦ by
      rw [disjoint_left]
      intro z hzV hzV'
      have hzcl : z ∈ closure A := interior_subset hzV.1.1
      have hV'o : IsOpen V' := (h𝒱G hV').1
      obtain ⟨b, hbV', hbA⟩ := mem_closure_iff.1 hzcl V' hV'o hzV'
      exact hbA.2 (mem_sUnion.2 ⟨V', hV', hbV'⟩)
    have hM' : insert V 𝒱₀ ⊆ Good ∧ (insert V 𝒱₀).PairwiseDisjoint id := by
      refine ⟨insert_subset hVG h𝒱G, ?_⟩
      rw [pairwiseDisjoint_insert]
      exact ⟨h𝒱disj, fun V' hV' _ ↦ hVdisj V' hV'⟩
    have hVmem : V ∈ 𝒱₀ := (h𝒱max hM' (subset_insert V 𝒱₀)) (mem_insert V 𝒱₀)
    exact haA.2 (mem_sUnion.2 ⟨V, hVmem, ⟨haO, haA.1⟩, hai⟩)
  -- By Claim 1, `A` is second countable, hence Lindelöf.
  have : SecondCountableTopology A := secondCountable_of_nowhereDense D hAnd
  have : LindelofSpace A := inferInstance
  have hAlind : IsLindelof A := isLindelof_iff_lindelofSpace.2 inferInstance
  obtain ⟨I₁, hI₁cnt, hI₁cov⟩ := (isLindelof_iff_countable_subcover.1 hAlind) U hUo
    (sdiff_subset.trans hWcov)
  refine ⟨I₀ ∪ I₁, hI₀cnt.union hI₁cnt, fun x hxW ↦ ?_⟩
  by_cases hxV : x ∈ ⋃₀ 𝒱₀
  · rcases mem_sUnion.1 hxV with ⟨V, hV, hxVm⟩
    exact mem_iUnion₂.2 ⟨iOf ⟨V, hV⟩, Or.inl ⟨⟨V, hV⟩, rfl⟩, hiOf ⟨V, hV⟩ hxVm⟩
  · rcases mem_iUnion₂.1 (hI₁cov ⟨hxW, hxV⟩) with ⟨i, hi, hxi⟩
    exact mem_iUnion₂.2 ⟨i, Or.inr hi, hxi⟩

/-- `XSet D` is Corson compact via its embedding into `Σ(ℝ^(ℕ ⊕ OmegaOne))`. -/
private theorem corsonCompactSpace_XSet (D : KunenData) : CorsonCompactSpace (XSet D) := by
  have : CompactSpace (XSet D) := isCompact_iff_compactSpace.1 (isClosed_XSet D).isCompact
  let e : XSet D → (ℕ ⊕ OmegaOne → ℝ) := fun x s ↦
    match s with
    | Sum.inl n => if x.val.1 n then 1 else 0
    | Sum.inr α => if x.val.2 α then 1 else 0
  have he_cont : Continuous e := by
    refine continuous_pi fun s ↦ ?_
    cases s with
    | inl n =>
      exact (continuous_of_discreteTopology (f := fun b : Bool ↦ if b then (1 : ℝ) else 0)).comp
        (((continuous_apply n).comp continuous_fst).comp continuous_subtypeVal)
    | inr α =>
      exact (continuous_of_discreteTopology (f := fun b : Bool ↦ if b then (1 : ℝ) else 0)).comp
        (((continuous_apply α).comp continuous_snd).comp continuous_subtypeVal)
  have he_inj : Injective e := by
    intro x y hEq
    apply Subtype.ext; apply Prod.ext
    · funext n
      have h1 := congrFun hEq (Sum.inl n)
      cases hx : x.val.1 n <;> cases hy : y.val.1 n <;> simp [e, hx, hy] at h1 ⊢
    · funext α
      have h1 := congrFun hEq (Sum.inr α)
      cases hx : x.val.2 α <;> cases hy : y.val.2 α <;> simp [e, hx, hy] at h1 ⊢
  refine ⟨inferInstance, inferInstance, ℕ ⊕ OmegaOne, e,
    (he_cont.isClosedEmbedding he_inj).isEmbedding, fun x ↦ ?_⟩
  have hsub : {s : ℕ ⊕ OmegaOne | e x s ≠ 0} ⊆
      range Sum.inl ∪ Sum.inr '' {α : OmegaOne | x.val.2 α = true} := by
    rintro (n | α) hs
    · exact Or.inl ⟨n, rfl⟩
    · refine Or.inr ⟨α, ?_, rfl⟩
      by_contra hf
      have hbf : x.val.2 α = false := Bool.eq_false_iff.2 hf
      simp only [ne_eq, mem_ofPred_eq, hbf, Bool.false_eq_true, ↓reduceIte, not_true_eq_false,
          e] at hs
  exact ((countable_range Sum.inl).union ((countable_support_XSet D x.property).image _)).mono hsub

/-! ### Kunen's 1981 space (`Type 0`) and all 28 Compact Hausdorff properties -/

/-- Fixed `KunenData` extracted from `ContinuumHypothesis`. -/
private def chosenData (h : ContinuumHypothesis) : KunenData :=
  Classical.choice (exists_kunenData h)

/-- Kunen's 1981 CH ccc, perfectly normal, non-metrizable Corson compactum (`Type 0`). -/
def Space (h : ContinuumHypothesis) : Type :=
  XSet (chosenData h)

/-- The subspace topology on `Space h`, inherited from `(ℕ → Bool) × (OmegaOne → Bool)`. -/
@[instance_reducible]
def spaceTopology (h : ContinuumHypothesis) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (XSet (chosenData h)))

/-- The `TopologicalSpace` instance on `Space h`. -/
instance instTopologicalSpace (h : ContinuumHypothesis) : TopologicalSpace (Space h) :=
  spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : ContinuumHypothesis} : CompactSpace (Space h) :=
  isCompact_iff_compactSpace.1 (isClosed_XSet (chosenData h)).isCompact

/-- `Space h` is compact (instance). -/
instance instCompactSpace (h : ContinuumHypothesis) : CompactSpace (Space h) :=
  compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : ContinuumHypothesis} : T2Space (Space h) :=
  inferInstanceAs (T2Space (XSet (chosenData h)))

/-- `Space h` is Hausdorff (instance). -/
instance instT2Space (h : ContinuumHypothesis) : T2Space (Space h) :=
  t2Space

/-- `Space h` is zero-dimensional. -/
theorem zeroDimensionalSpace {h : ContinuumHypothesis} : ZeroDimensionalSpace (Space h) :=
  zeroDimensionalSpace_of_isInducing
    (X := XSet (chosenData h)) (Y := Ambient) IsEmbedding.subtypeVal.isInducing

/-- `Space h` is zero-dimensional (instance). -/
instance instZeroDimensionalSpace (h : ContinuumHypothesis) : ZeroDimensionalSpace (Space h) :=
  zeroDimensionalSpace

/-- `Space h` is Corson compact. -/
theorem corsonCompactSpace {h : ContinuumHypothesis} : CorsonCompactSpace (Space h) :=
  corsonCompactSpace_XSet (chosenData h)

/-- `Space h` is Corson compact (instance). -/
instance instCorsonCompactSpace (h : ContinuumHypothesis) : CorsonCompactSpace (Space h) :=
  corsonCompactSpace

/-- `Space h` satisfies the countable chain condition. -/
theorem countableChainCondition {h : ContinuumHypothesis} :
    ∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  ccc_XSet (chosenData h)

/-- Every finite power `Fin k → Space h` satisfies the countable chain condition. -/
theorem countableChainCondition_fin_pi {h : ContinuumHypothesis} (k : ℕ) :
    ∀ S : Set (Set (Fin k → Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  ccc_fin_pi_XSet (chosenData h) k

/-- The square `Space h × Space h` satisfies the countable chain condition. -/
theorem countableChainCondition_prod {h : ContinuumHypothesis} :
    ∀ S : Set (Set (Space h × Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  let e : (Fin 2 → Space h) ≃ₜ (Space h × Space h) :=
    { toFun := fun f ↦ (f 0, f 1)
      invFun := fun p i ↦ if i = 0 then p.1 else p.2
      left_inv := fun f ↦ funext fun i ↦ by fin_cases i <;> rfl
      right_inv := fun p ↦ rfl
      continuous_toFun := (continuous_apply 0).prodMk (continuous_apply 1)
      continuous_invFun := continuous_pi fun i ↦ by
        fin_cases i
        · exact continuous_fst
        · exact continuous_snd }
  exact ccc_of_continuous_surjective e.continuous e.surjective (countableChainCondition_fin_pi 2)

/-- The cube `(Space h × Space h) × Space h` satisfies the countable chain condition. -/
theorem countableChainCondition_cube {h : ContinuumHypothesis} :
    ∀ S : Set (Set ((Space h × Space h) × Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  let e : (Fin 3 → Space h) ≃ₜ ((Space h × Space h) × Space h) :=
    { toFun := fun f ↦ ((f 0, f 1), f 2)
      invFun := fun p i ↦ match i with | ⟨0, _⟩ => p.1.1 | ⟨1, _⟩ => p.1.2 | ⟨2, _⟩ => p.2
      left_inv := fun f ↦ funext fun i ↦ by fin_cases i <;> rfl
      right_inv := fun p ↦ rfl
      continuous_toFun := ((continuous_apply 0).prodMk (continuous_apply 1)).prodMk
        (continuous_apply 2)
      continuous_invFun := continuous_pi fun i ↦ by
        fin_cases i
        · exact continuous_fst.comp continuous_fst
        · exact continuous_snd.comp continuous_fst
        · exact continuous_snd }
  exact ccc_of_continuous_surjective e.continuous e.surjective (countableChainCondition_fin_pi 3)

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : ContinuumHypothesis} : ¬ SeparableSpace (Space h) :=
  not_separableSpace_XSet (chosenData h)

/-- `Space h` is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace {h : ContinuumHypothesis} :
    HereditarilyLindelofSpace (Space h) :=
  hereditarilyLindelofSpace_XSet (chosenData h)

/-- `Space h` is hereditarily Lindelöf (instance). -/
instance instHereditarilyLindelofSpace (h : ContinuumHypothesis) :
    HereditarilyLindelofSpace (Space h) :=
  hereditarilyLindelofSpace

/-- `Space h` is perfectly normal (`T₆*`). -/
theorem perfectlyNormalSpace {h : ContinuumHypothesis} : PerfectlyNormalSpace (Space h) :=
  TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

/-- `Space h` is perfectly normal (instance). -/
instance instPerfectlyNormalSpace (h : ContinuumHypothesis) : PerfectlyNormalSpace (Space h) :=
  perfectlyNormalSpace

/-- `Space h` is completely normal. -/
theorem completelyNormalSpace {h : ContinuumHypothesis} : CompletelyNormalSpace (Space h) :=
  inferInstance

/-- `Space h` is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace {h : ContinuumHypothesis} :
    HereditarilyParacompactSpace (Space h) :=
  CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact

/-- `Space h` is hereditarily paracompact (instance). -/
instance instHereditarilyParacompactSpace (h : ContinuumHypothesis) :
    HereditarilyParacompactSpace (Space h) :=
  hereditarilyParacompactSpace

/-- `Space h` is first countable. -/
theorem firstCountableTopology {h : ContinuumHypothesis} : FirstCountableTopology (Space h) :=
  TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- `Space h` is first countable (instance). -/
instance instFirstCountableTopology (h : ContinuumHypothesis) : FirstCountableTopology (Space h) :=
  firstCountableTopology

/-- `Space h` is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace {h : ContinuumHypothesis} : FrechetUrysohnSpace (Space h) :=
  inferInstance

/-- `Space h` is sequential. -/
theorem sequentialSpace {h : ContinuumHypothesis} : SequentialSpace (Space h) :=
  inferInstance

/-- `Space h` has countable tightness. -/
theorem countablyTightSpace {h : ContinuumHypothesis} : CountablyTightSpace (Space h) :=
  CompactHausdorff.sequential_countablyTight

/-- `Space h` is radial. -/
theorem radialSpace {h : ContinuumHypothesis} : RadialSpace (Space h) :=
  CompactHausdorff.frechetUrysohn_radial

/-- `Space h` is sequentially compact. -/
theorem seqCompactSpace {h : ContinuumHypothesis} : SeqCompactSpace (Space h) :=
  have := radialSpace (h := h)
  CompactHausdorff.radial_compact_t2_seqCompact

/-- `Space h` is uncountable. -/
theorem not_countable {h : ContinuumHypothesis} : ¬ Countable (Space h) := fun _ ↦
  not_separableSpace (h := h) inferInstance

/-- `Space h` is infinite. -/
theorem not_finite {h : ContinuumHypothesis} : ¬ Finite (Space h) := fun _ ↦
  not_countable (h := h) inferInstance

/-- `Space h` is nonempty. -/
theorem nonempty {h : ContinuumHypothesis} : Nonempty (Space h) := by
  by_contra hne
  have : IsEmpty (Space h) := not_nonempty_iff.1 hne
  exact not_finite (h := h) inferInstance

/-- `Space h` is nonempty (instance). -/
instance instNonempty (h : ContinuumHypothesis) : Nonempty (Space h) :=
  nonempty

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : ContinuumHypothesis} : Nontrivial (Space h) := by
  by_contra hnt
  have : Subsingleton (Space h) := not_nontrivial_iff_subsingleton.1 hnt
  exact not_finite (h := h) inferInstance

/-- `Space h` is nontrivial (instance). -/
instance instNontrivial (h : ContinuumHypothesis) : Nontrivial (Space h) :=
  nontrivial

/-- `Space h` has a nontrivial convergent sequence. -/
theorem hasNontrivialConvergentSequence {h : ContinuumHypothesis} :
    HasNontrivialConvergentSequence (Space h) :=
  have := seqCompactSpace (h := h)
  CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence (not_finite (h := h))

/-- `Space h` has weight at most `𝔠` (via finite cylinders in `Ambient`). -/
theorem weightAtMostContinuum {h : ContinuumHypothesis} : WeightAtMostContinuum (Space h) := by
  classical
  let cylS : Finset (ℕ × Bool) × Finset (OmegaOne × Bool) → Set (Space h) :=
    fun p ↦ Subtype.val ⁻¹' cyl p.1 p.2
  refine ⟨⟨range cylS, ?_, ?_⟩⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨p, rfl⟩
      exact (isClopen_cyl p.1 p.2).isOpen.preimage continuous_subtypeVal
    · intro x W hxW hWo
      obtain ⟨U, hUo, rfl⟩ := isOpen_induced_iff.1 hWo
      obtain ⟨I, J, hsub⟩ := exists_cyl_subset hUo hxW
      let p : Finset (ℕ × Bool) × Finset (OmegaOne × Bool) :=
        (I.image fun n ↦ (n, x.val.1 n), J.image fun ξ ↦ (ξ, x.val.2 ξ))
      refine ⟨cylS p, ⟨p, rfl⟩, ⟨?_, ?_⟩, fun y hy ↦ hsub hy⟩
      · intro q hq; rcases Finset.mem_image.1 hq with ⟨n, _, rfl⟩; rfl
      · intro q hq; rcases Finset.mem_image.1 hq with ⟨ξ, _, rfl⟩; rfl
  · have h1 : #(Finset (ℕ × Bool)) ≤ ℵ₀ := Cardinal.mk_le_aleph0
    have h2 : #(Finset (OmegaOne × Bool)) ≤ ℵ₁ := by
      have hinf : Infinite (OmegaOne × Bool) := by
        have : Infinite OmegaOne := Cardinal.aleph0_le_mk_iff.1
          (mk_omegaOne.symm ▸ Cardinal.aleph0_le_aleph 1)
        infer_instance
      rw [Cardinal.mk_finset_of_infinite, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
        mk_omegaOne]
      have hb : #Bool ≤ ℵ₁ :=
        Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_aleph_one.le
      exact (mul_le_mul_right hb _).trans_eq (Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le)
    calc #(range cylS) ≤ #(Finset (ℕ × Bool) × Finset (OmegaOne × Bool)) := Cardinal.mk_range_le
      _ = #(Finset (ℕ × Bool)) * #(Finset (OmegaOne × Bool)) := by
          rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
      _ ≤ ℵ₁ * ℵ₁ := mul_le_mul' (h1.trans Cardinal.aleph0_lt_aleph_one.le) h2
      _ = ℵ₁ := Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le
      _ ≤ 𝔠 := Cardinal.aleph_one_le_continuum

/-- `Space h` has cardinality at most `𝔠`. -/
theorem cardinalityAtMostContinuum {h : ContinuumHypothesis} : #(Space h) ≤ 𝔠 :=
  have := weightAtMostContinuum (h := h)
  CompactHausdorff.corsonCompact_weightAtMostContinuum_cardAtMostContinuum

/-- `Space h` is not metrizable. -/
theorem not_metrizableSpace {h : ContinuumHypothesis} : ¬ MetrizableSpace (Space h) := fun _ ↦ by
  let := TopologicalSpace.metrizableSpaceMetric (Space h)
  exact not_separableSpace (h := h) inferInstance

/-- `Space h` is not hereditarily separable. -/
theorem not_hereditarilySeparableSpace {h : ContinuumHypothesis} :
    ¬ HereditarilySeparableSpace (Space h) := fun _ ↦
  not_separableSpace (h := h) CompactHausdorff.hereditarilySeparable_separable

/-- `Space h` is not scattered. -/
theorem not_scatteredSpace {h : ContinuumHypothesis} : ¬ ScatteredSpace (Space h) := fun _ ↦
  not_countable (h := h) CompactHausdorff.compact_t2_scattered_firstCountable_countable

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : ContinuumHypothesis} : ¬ ContainsBetaNat (Space h) := fun _ ↦
  have := countablyTightSpace (h := h)
  CompactHausdorff.containsBetaNat_not_countablyTight this

/-- `Space h` is not an F-space. -/
theorem not_fSpace {h : ContinuumHypothesis} : ¬ FSpace (Space h) := fun _ ↦
  not_containsBetaNat (h := h)
    (CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat (not_finite (h := h)))

/-- `Space h` is not extremally disconnected. -/
theorem not_extremallyDisconnected {h : ContinuumHypothesis} :
    ¬ ExtremallyDisconnected (Space h) := fun _ ↦
  not_fSpace (h := h) CompactHausdorff.extremallyDisconnected_fSpace

/-- `Space h` is not linearly orderable. -/
theorem not_linearlyOrderable {h : ContinuumHypothesis} :
    ¬ ∃ o : LinearOrder (Space h), @OrderTopology (Space h) _ o.toPreorder := fun ho ↦
  not_metrizableSpace (h := h) (CompactHausdorff.corsonCompact_linearlyOrderable_metrizable ho)

/-- `Space h` is not dyadic. -/
theorem not_dyadicSpace {h : ContinuumHypothesis} : ¬ DyadicSpace (Space h) := fun _ ↦
  have := weightAtMostContinuum (h := h)
  not_separableSpace (h := h) CompactHausdorff.dyadic_weightAtMostContinuum_separable

/-- `Space h` is not Eberlein compact. -/
theorem not_eberleinCompactSpace {h : ContinuumHypothesis} : ¬ EberleinCompactSpace (Space h) :=
  fun _ ↦ not_metrizableSpace (h := h)
    (CompactHausdorff.eberleinCompact_ccc_metrizable (countableChainCondition (h := h)))

/-- `Space h` is not preconnected (hence disconnected). -/
theorem not_preconnectedSpace {h : ContinuumHypothesis} : ¬ PreconnectedSpace (Space h) :=
  not_preconnectedSpace_of_nontrivial

end TopologyByExample.KunenChCorson
