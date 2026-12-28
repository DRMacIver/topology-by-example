/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# Hereditarily finally dense subspaces of a power of two

A set `S` of functions from `ω₁` to the group with two elements is finally dense from `β` if every
condition on finitely many coordinates `≥ β` is satisfied by infinitely many members of `S`. A set
`X` of functions is hereditarily finally dense if every infinite subset of `X` is finally dense from
some countable ordinal. This notion is due to Hajnal and Juhász.

We show that a hereditarily finally dense set `X` is hereditarily separable and completely normal.
If moreover every function on a countable initial segment of `ω₁` is the restriction of a member of
`X`, then `X` is countably compact and not compact.

## References

* A. Hajnal, I. Juhász, *A separable normal topological group need not be Lindelöf*, General
  Topology Appl. 6 (1976), 199–205.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.FinallyDense

/-- There are `ℵ₁` countable ordinals. -/
public theorem mk_omegaOne : Cardinal.mk OmegaOne = Cardinal.aleph 1 := by simp [OmegaOne]

/-- Functions from `ω₁` to the group with two elements. -/
public abbrev Cube : Type := OmegaOne → ZMod 2

/-- The set of all functions which agree with `e` on the finite set `a`. -/
@[expose] public def cyl (a : Finset OmegaOne) (e : Cube) : Set Cube := {y | ∀ ν ∈ a, y ν = e ν}

/-- Every condition on finitely many coordinates `≥ β` holds for infinitely many members. -/
@[expose] public def DenseFrom (S : Set Cube) (β : OmegaOne) : Prop :=
  ∀ b : Finset OmegaOne, (∀ ν ∈ b, β ≤ ν) → ∀ e : Cube, (S ∩ cyl b e).Infinite

/-- Every infinite subset is finally dense from some countable ordinal. -/
@[expose] public def HFD (X : Set Cube) : Prop :=
  ∀ S ⊆ X, S.Infinite → ∃ β, DenseFrom S β

public theorem HFD.mono {X Y : Set Cube} (h : HFD X) (hY : Y ⊆ X) : HFD Y :=
  fun S hS ↦ h S (hS.trans hY)

theorem DenseFrom.mono {S : Set Cube} {β γ : OmegaOne} (h : DenseFrom S β) (hβ : β ≤ γ) :
    DenseFrom S γ := fun b hb ↦ h b fun ν hν ↦ hβ.trans (hb ν hν)

public theorem mem_cyl_self (a : Finset OmegaOne) (e : Cube) : e ∈ cyl a e := fun _ _ ↦ rfl

public theorem isClopen_cyl (a : Finset OmegaOne) (e : Cube) : IsClopen (cyl a e) := by
  have : cyl a e = ⋂ ν ∈ a, (fun y : Cube ↦ y ν) ⁻¹' {e ν} := by
    ext y
    simp [cyl]
  rw [this]
  exact isClopen_biInter_finset fun ν _ ↦ (isClopen_discrete _).preimage (continuous_apply ν)

/-- The sets `cyl a x` form a neighbourhood base at `x`. -/
public theorem exists_cyl {x : Cube} {U : Set Cube} (hU : U ∈ 𝓝 x) : ∃ a, cyl a x ⊆ U := by
  obtain ⟨V, hV, ho, hx⟩ := mem_nhds_iff.mp hU
  obtain ⟨a, u, hu, hs⟩ := isOpen_pi_iff.mp ho x hx
  refine ⟨a, fun y hy ↦ hV (hs fun ν hν ↦ ?_)⟩
  rw [hy ν hν]
  exact (hu ν hν).2

private theorem zmod_eq {u v : ZMod 2} (h : u = 1 ↔ v = 1) : u = v := by
  revert u v
  decide

/-- A cylinder is determined by the finite set `a` and a subset of `a`. -/
private theorem cyl_eq (a : Finset OmegaOne) (e : Cube) :
    cyl a e = cyl a fun ν ↦ if ν ∈ a.filter (fun ν ↦ e ν = 1) then 1 else 0 := by
  ext y
  refine forall₂_congr fun ν hν ↦ ?_
  have : (if ν ∈ a.filter (fun ν ↦ e ν = 1) then (1 : ZMod 2) else 0) = e ν := by
    refine zmod_eq ?_
    by_cases h : e ν = 1 <;> simp [hν, h]
  exact iff_of_eq (congrArg (y ν = ·) this.symm)

/-- There are countably many finite sets of ordinals below a countable ordinal. -/
public theorem countable_below (β : OmegaOne) :
    {a : Finset OmegaOne | ∀ ν ∈ a, ν < β}.Countable :=
  ((countable_ofPred_finite_subset (OmegaOne.countable_Iio β)).preimage
    (f := fun a : Finset OmegaOne ↦ (a : Set OmegaOne)) Finset.coe_injective).mono fun a ha ↦
      show (a : Set OmegaOne).Finite ∧ (a : Set OmegaOne) ⊆ Iio β from
        ⟨a.finite_toSet, fun ν hν ↦ ha ν hν⟩

/-- Closing off under a function of two finite sets of countable ordinals. -/
public theorem exists_closed (g : Finset OmegaOne → Finset OmegaOne → OmegaOne) (β₀ : OmegaOne) :
    ∃ β, β₀ ≤ β ∧ ∀ a t : Finset OmegaOne, (∀ ν ∈ a, ν < β) → (∀ ν ∈ t, ν < β) → g a t ≤ β := by
  have step (δ : OmegaOne) : ∃ γ, δ < γ ∧
      ∀ a t : Finset OmegaOne, (∀ ν ∈ a, ν < δ) → (∀ ν ∈ t, ν < δ) → g a t < γ := by
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable
      (((countable_below δ).prod (countable_below δ)).image fun p ↦ g p.1 p.2)
    obtain ⟨γ', hγ'⟩ := exists_gt (max γ δ)
    refine ⟨γ', (le_max_right _ _).trans_lt hγ', fun a t ha ht ↦ ?_⟩
    exact (hγ ⟨(a, t), ⟨ha, ht⟩, rfl⟩).trans_lt ((le_max_left _ _).trans_lt hγ')
  choose f hf hg using step
  let β : ℕ → OmegaOne := fun n ↦ f^[n] β₀
  have hs (n : ℕ) : β (n + 1) = f (β n) := Function.iterate_succ_apply' f n β₀
  have hlt (n : ℕ) : β n < β (n + 1) := hs n ▸ hf _
  have hmono : StrictMono β := strictMono_nat_of_lt_succ hlt
  have hne : {b | ∀ n, β n ≤ b}.Nonempty := by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range β)
    exact ⟨b, fun n ↦ hb (mem_range_self n)⟩
  let b := wellFounded_lt.min _ hne
  have hb : ∀ n, β n ≤ b := wellFounded_lt.min_mem _ hne
  have hfin (a : Finset OmegaOne) (ha : ∀ ν ∈ a, ν < b) : ∃ n, ∀ ν ∈ a, ν < β n := by
    induction a using Finset.induction_on with
    | empty => exact ⟨0, by simp⟩
    | insert ν a _ ih =>
      obtain ⟨n, hn⟩ := ih fun μ hμ ↦ ha μ (Finset.mem_insert_of_mem hμ)
      have : ∃ m, ν < β m := by
        by_contra! h
        exact wellFounded_lt.not_lt_min _ h (ha ν (Finset.mem_insert_self _ _))
      obtain ⟨m, hm⟩ := this
      refine ⟨max n m, fun μ hμ ↦ ?_⟩
      rcases Finset.mem_insert.mp hμ with rfl | hμ
      · exact hm.trans_le (hmono.monotone (le_max_right _ _))
      · exact (hn μ hμ).trans_le (hmono.monotone (le_max_left _ _))
  refine ⟨b, hb 0, fun a t ha ht ↦ ?_⟩
  obtain ⟨n, hn⟩ := hfin (a ∪ t) fun ν hν ↦
    (Finset.mem_union.mp hν).elim (ha ν) (ht ν)
  refine ((hg (β n) a t (fun ν hν ↦ hn ν (Finset.mem_union_left _ hν))
    fun ν hν ↦ hn ν (Finset.mem_union_right _ hν)).le).trans ?_
  exact (hs n).symm.trans_le (hb (n + 1))

/-- The traces of `S` on cylinders with support below `β` are finally dense from `β` or finite. -/
@[expose] public def Good (S : Set Cube) (β : OmegaOne) : Prop :=
  ∀ a : Finset OmegaOne, (∀ ν ∈ a, ν < β) → ∀ e : Cube, (S ∩ cyl a e).Infinite →
    DenseFrom (S ∩ cyl a e) β

/-- Good ordinals exist, simultaneously for countably many sets. -/
public theorem HFD.exists_good {X : Set Cube} (hX : HFD X) {ι : Type*} [Countable ι]
    (S : ι → Set Cube) (hS : ∀ i, S i ⊆ X) (β₀ : OmegaOne) :
    ∃ β, β₀ ≤ β ∧ ∀ i, Good (S i) β := by
  let c (t : Finset OmegaOne) : Cube := fun ν ↦ if ν ∈ t then 1 else 0
  have h1 (i : ι) (a t : Finset OmegaOne) : ∃ β, (S i ∩ cyl a (c t)).Infinite →
      DenseFrom (S i ∩ cyl a (c t)) β := by
    by_cases h : (S i ∩ cyl a (c t)).Infinite
    · obtain ⟨β, hβ⟩ := hX _ (inter_subset_left.trans (hS i)) h
      exact ⟨β, fun _ ↦ hβ⟩
    · exact ⟨β₀, fun h' ↦ (h h').elim⟩
  choose g hg using h1
  have h2 (a t : Finset OmegaOne) : ∃ β, ∀ i, g i a t ≤ β := by
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range fun i ↦ g i a t)
    exact ⟨β, fun i ↦ hβ (mem_range_self i)⟩
  choose G hG using h2
  obtain ⟨β, hβ, hc⟩ := exists_closed G β₀
  refine ⟨β, hβ, fun i a ha e hi ↦ ?_⟩
  rw [cyl_eq] at hi ⊢
  exact (hg i a _ hi).mono ((hG _ _ i).trans
    (hc a _ ha fun ν hν ↦ ha ν (Finset.mem_of_mem_filter ν hν)))

/-- If infinitely many members of `S` satisfy every finite part of `x` below a good ordinal, then
infinitely many members of `S` lie in every neighbourhood of `x`. -/
public theorem Good.infinite {S : Set Cube} {β : OmegaOne} (h : Good S β) {x : Cube}
    (hx : ∀ a : Finset OmegaOne, (∀ ν ∈ a, ν < β) → (S ∩ cyl a x).Infinite)
    (a : Finset OmegaOne) : (S ∩ cyl a x).Infinite := by
  have h1 := h (a.filter (· < β)) (fun ν hν ↦ (Finset.mem_filter.mp hν).2) x
    (hx _ fun ν hν ↦ (Finset.mem_filter.mp hν).2) (a.filter (β ≤ ·))
    (fun ν hν ↦ (Finset.mem_filter.mp hν).2) x
  refine h1.mono ?_
  rintro y ⟨⟨hy, h1⟩, h2⟩
  refine ⟨hy, fun ν hν ↦ ?_⟩
  rcases lt_or_ge ν β with h | h
  · exact h1 ν (Finset.mem_filter.mpr ⟨hν, h⟩)
  · exact h2 ν (Finset.mem_filter.mpr ⟨hν, h⟩)

/-- Points of the closure in terms of cylinders. -/
public theorem mem_closure_of_cyl {D : Set Cube} {x : Cube} (h : ∀ a, (D ∩ cyl a x).Nonempty) :
    x ∈ closure D := by
  refine mem_closure_iff_nhds.mpr fun U hU ↦ ?_
  obtain ⟨a, ha⟩ := exists_cyl hU
  obtain ⟨y, hy, hya⟩ := h a
  exact ⟨y, ha hya, hy⟩

/-- Every subset of a hereditarily finally dense set has a countable dense subset. -/
public theorem HFD.exists_countable_dense {X : Set Cube} (hX : HFD X) {A : Set Cube} (hA : A ⊆ X) :
    ∃ D ⊆ A, D.Countable ∧ A ⊆ closure D := by
  let c (t : Finset OmegaOne) : Cube := fun ν ↦ if ν ∈ t then 1 else 0
  have h1 (a t : Finset OmegaOne) : ∃ T ⊆ A ∩ cyl a (c t), T.Countable ∧
      ∃ β, (A ∩ cyl a (c t)).Infinite ∧ DenseFrom T β ∨
        (A ∩ cyl a (c t)).Finite ∧ T = A ∩ cyl a (c t) := by
    by_cases h : (A ∩ cyl a (c t)).Finite
    · exact ⟨_, Subset.rfl, h.countable, ⊥, Or.inr ⟨h, rfl⟩⟩
    have hi : (A ∩ cyl a (c t)).Infinite := h
    let f := hi.natEmbedding
    have hf : Function.Injective fun n ↦ (f n : Cube) := Subtype.val_injective.comp f.injective
    have hs : range (fun n ↦ (f n : Cube)) ⊆ A ∩ cyl a (c t) :=
      range_subset_iff.mpr fun n ↦ (f n).property
    obtain ⟨β, hβ⟩ := hX _ (hs.trans (inter_subset_left.trans hA)) (infinite_range_of_injective hf)
    exact ⟨_, hs, countable_range _, β, Or.inl ⟨hi, hβ⟩⟩
  choose T hT hc g hg using h1
  obtain ⟨β, -, hβ⟩ := exists_closed g ⊥
  have hfin := countable_below β
  refine ⟨⋃ a ∈ {a : Finset OmegaOne | ∀ ν ∈ a, ν < β},
    ⋃ t ∈ {a : Finset OmegaOne | ∀ ν ∈ a, ν < β}, T a t, ?_,
    hfin.biUnion fun a _ ↦ hfin.biUnion fun t _ ↦ hc a t, fun x hx ↦ ?_⟩
  · exact iUnion₂_subset fun a _ ↦ iUnion₂_subset fun t _ ↦ (hT a t).trans inter_subset_left
  refine mem_closure_of_cyl fun a ↦ ?_
  let a₀ := a.filter (· < β)
  let t₀ := a₀.filter fun ν ↦ x ν = 1
  have ha₀ : ∀ ν ∈ a₀, ν < β := fun ν hν ↦ (Finset.mem_filter.mp hν).2
  have ht₀ : ∀ ν ∈ t₀, ν < β := fun ν hν ↦ ha₀ ν (Finset.mem_of_mem_filter ν hν)
  have hxc : x ∈ cyl a₀ (c t₀) := by
    have := mem_cyl_self a₀ x
    rwa [cyl_eq] at this
  have hsub : T a₀ t₀ ⊆ ⋃ a ∈ {a : Finset OmegaOne | ∀ ν ∈ a, ν < β},
      ⋃ t ∈ {a : Finset OmegaOne | ∀ ν ∈ a, ν < β}, T a t := fun y hy ↦
    mem_iUnion₂.mpr ⟨a₀, ha₀, mem_iUnion₂.mpr ⟨t₀, ht₀, hy⟩⟩
  rcases hg a₀ t₀ with ⟨-, hd⟩ | ⟨-, he⟩
  · obtain ⟨y, hy, hya⟩ := ((hd.mono (hβ _ _ ha₀ ht₀)) (a.filter (β ≤ ·))
      (fun ν hν ↦ (Finset.mem_filter.mp hν).2) x).nonempty
    refine ⟨y, hsub hy, fun ν hν ↦ ?_⟩
    rcases lt_or_ge ν β with h | h
    · have hν₀ : ν ∈ a₀ := Finset.mem_filter.mpr ⟨hν, h⟩
      rw [(hT _ _ hy).2 ν hν₀, hxc ν hν₀]
    · exact hya ν (Finset.mem_filter.mpr ⟨hν, h⟩)
  · exact ⟨x, hsub (he ▸ ⟨hx, hxc⟩), mem_cyl_self a x⟩

/-- A hereditarily finally dense set is hereditarily separable. -/
public theorem HFD.hereditarilySeparable {X : Set Cube} (hX : HFD X) :
    HereditarilySeparableSpace X := by
  refine ⟨fun S ↦ ?_⟩
  obtain ⟨D, hD, hc, hd⟩ := hX.exists_countable_dense (A := Subtype.val '' S)
    (image_subset_iff.mpr fun x _ ↦ x.property)
  have hinj : Function.Injective fun s : S ↦ (s.val : Cube) :=
    Subtype.val_injective.comp Subtype.val_injective
  have hind : IsInducing fun s : S ↦ (s.val : Cube) :=
    IsInducing.subtypeVal.comp IsInducing.subtypeVal
  refine ⟨⟨(fun s : S ↦ (s.val : Cube)) ⁻¹' D, hc.preimage hinj, fun x ↦ ?_⟩⟩
  rw [hind.closure_eq_preimage_closure_image, mem_preimage, image_preimage_eq_of_subset]
  · exact hd ⟨x.val, x.property, rfl⟩
  · rintro _ hy
    obtain ⟨z, hz, rfl⟩ := hD hy
    exact ⟨⟨z, hz⟩, rfl⟩

/-- The restriction of functions to a countable initial segment. -/
private def restr (β : OmegaOne) (y : Cube) (ν : Iio β) : ZMod 2 := y ν

private theorem continuous_restr (β : OmegaOne) : Continuous (restr β) :=
  continuous_pi fun ν ↦ continuous_apply ν.val

private theorem restr_eq {β : OmegaOne} {x y : Cube} (h : restr β x = restr β y) {ν : OmegaOne}
    (hν : ν < β) : x ν = y ν := congrFun h ⟨ν, hν⟩

/-- Restriction to a good ordinal keeps separated sets separated. -/
private theorem separated {A B R : Set Cube} (hRB : B ⊆ closure R) (hR : R ⊆ B) {β : OmegaOne}
    (hβ : Good R β) (hAB : Disjoint A (closure B))
    (ha : ∀ r ∈ R, ∃ a : Finset OmegaOne, (∀ ν ∈ a, ν < β) ∧ Disjoint (cyl a r) A) :
    Disjoint (restr β '' A) (closure (restr β '' B)) := by
  rw [disjoint_left]
  rintro _ ⟨x, hx, rfl⟩ hcl
  have hcl : restr β x ∈ closure (restr β '' R) := by
    refine closure_minimal ?_ isClosed_closure hcl
    rintro _ ⟨y, hy, rfl⟩
    exact image_closure_subset_closure_image (continuous_restr β) ⟨y, hRB hy, rfl⟩
  by_cases h : ∀ a : Finset OmegaOne, (∀ ν ∈ a, ν < β) → (R ∩ cyl a x).Infinite
  · exact disjoint_left.mp hAB hx (closure_mono hR
      (mem_closure_of_cyl fun a ↦ (hβ.infinite h a).nonempty))
  push Not at h
  obtain ⟨a, haβ, hfin⟩ := h
  let W : Set (Iio β → ZMod 2) := {z | ∀ ν : Iio β, ν.val ∈ a → z ν = x ν}
  have hWo : IsOpen W := by
    have : W = ⋂ ν ∈ a.subtype (· < β), (fun z : Iio β → ZMod 2 ↦ z ν) ⁻¹' {x ν} := by
      ext z
      simp [W]
    rw [this]
    exact isOpen_biInter_finset fun ν _ ↦ (isOpen_discrete _).preimage (continuous_apply ν)
  have h1 : restr β x ∈ closure (W ∩ restr β '' R) := hWo.inter_closure ⟨fun _ _ ↦ rfl, hcl⟩
  have h2 : W ∩ restr β '' R ⊆ restr β '' (R ∩ cyl a x) := by
    rintro _ ⟨hz, r, hr, rfl⟩
    exact ⟨r, ⟨hr, fun ν hν ↦ hz ⟨ν, haβ ν hν⟩ hν⟩, rfl⟩
  have h3 : restr β x ∈ restr β '' (R ∩ cyl a x) :=
    closure_minimal h2 (hfin.image _).isClosed h1
  obtain ⟨r, ⟨hr, -⟩, he⟩ := h3
  obtain ⟨b, hb, hd⟩ := ha r hr
  exact disjoint_left.mp hd (fun ν hν ↦ (restr_eq he (hb ν hν)).symm) hx

/-- Separated subsets of a hereditarily finally dense set have disjoint open neighbourhoods. -/
private theorem separatedNhds {X : Set Cube} (hX : HFD X) {A B : Set Cube} (hA : A ⊆ X)
    (hB : B ⊆ X) (hAB : Disjoint A (closure B)) (hBA : Disjoint B (closure A)) :
    SeparatedNhds A B := by
  obtain ⟨S, hSA, hSc, hSd⟩ := hX.exists_countable_dense hA
  obtain ⟨R, hRB, hRc, hRd⟩ := hX.exists_countable_dense hB
  have cylinder {E : Set Cube} {r : Cube} (hr : r ∉ closure E) :
      ∃ a : Finset OmegaOne, Disjoint (cyl a r) E := by
    obtain ⟨a, ha⟩ := exists_cyl (isClosed_closure.isOpen_compl.mem_nhds hr)
    exact ⟨a, disjoint_left.mpr fun y hy hE ↦ ha hy (subset_closure hE)⟩
  have h1 (r : R) : ∃ a : Finset OmegaOne, Disjoint (cyl a r.val) A :=
    cylinder (disjoint_left.mp hBA (hRB r.property))
  have h2 (s : S) : ∃ a : Finset OmegaOne, Disjoint (cyl a s.val) B :=
    cylinder (disjoint_left.mp hAB (hSA s.property))
  choose a ha using h1
  choose b hb using h2
  have hcount : ((⋃ r, (a r : Set OmegaOne)) ∪ ⋃ s, (b s : Set OmegaOne)).Countable := by
    have := hRc.to_subtype
    have := hSc.to_subtype
    exact (countable_iUnion fun r ↦ (a r).countable_toSet).union
      (countable_iUnion fun s ↦ (b s).countable_toSet)
  obtain ⟨β₀, hβ₀⟩ := OmegaOne.bddAbove_of_countable hcount
  obtain ⟨β₁, hβ₁⟩ := exists_gt β₀
  obtain ⟨β, hβ, hg⟩ := hX.exists_good (fun i : Bool ↦ if i then S else R)
    (by rintro (_ | _); exacts [hRB.trans hB, hSA.trans hA]) β₁
  have hlt {ν : OmegaOne} (h : ν ∈ (⋃ r, (a r : Set OmegaOne)) ∪ ⋃ s, (b s : Set OmegaOne)) :
      ν < β := (hβ₀ h).trans_lt (hβ₁.trans_le hβ)
  have hs1 := separated hRd hRB (hg false) hAB fun r hr ↦ ⟨a ⟨r, hr⟩,
    fun ν hν ↦ hlt (Or.inl (mem_iUnion.mpr ⟨⟨r, hr⟩, hν⟩)), ha _⟩
  have hs2 := separated hSd hSA (hg true) hBA fun r hr ↦ ⟨b ⟨r, hr⟩,
    fun ν hν ↦ hlt (Or.inr (mem_iUnion.mpr ⟨⟨r, hr⟩, hν⟩)), hb _⟩
  have : Countable (Iio β) := (OmegaOne.countable_Iio β).to_subtype
  have hsep : SeparatedNhds (restr β '' A) (restr β '' B) :=
    separatedNhds_iff_disjoint.mpr (completely_normal hs2.symm hs1)
  exact (hsep.preimage (continuous_restr β)).mono (subset_preimage_image _ _)
    (subset_preimage_image _ _)

/-- A hereditarily finally dense set is completely normal. -/
public theorem HFD.completelyNormal {X : Set Cube} (hX : HFD X) : CompletelyNormalSpace X := by
  refine ⟨fun s t hst hts ↦ separatedNhds_iff_disjoint.mp ?_⟩
  have key {s t : Set X} (h : Disjoint (closure s) t) :
      Disjoint (Subtype.val '' t) (closure (Subtype.val '' s)) := by
    rw [disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ hcl
    refine disjoint_left.mp h ?_ hx
    rwa [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
  have := separatedNhds hX (A := Subtype.val '' s) (B := Subtype.val '' t)
    (image_subset_iff.mpr fun x _ ↦ x.property) (image_subset_iff.mpr fun x _ ↦ x.property)
    (key hts.symm) (key hst)
  exact (this.preimage continuous_subtypeVal).mono (subset_preimage_image _ _)
    (subset_preimage_image _ _)

/-- A hereditarily finally dense set with full countable projections is countably compact. -/
public theorem HFD.countablyCompact {X : Set Cube} (hX : HFD X)
    (hp : ∀ (β : OmegaOne) (y : Cube), ∃ x ∈ X, ∀ ν < β, x ν = y ν) : CountablyCompactSpace X := by
  refine isCountablyCompact_univ_iff.mp
    (isCountablyCompact_iff_infinite_subset_has_accPt.mpr fun B _ hB ↦ ?_)
  have hBi : (Subtype.val '' B).Infinite := hB.image Subtype.val_injective.injOn
  have hBX : Subtype.val '' B ⊆ X := image_subset_iff.mpr fun x _ ↦ x.property
  obtain ⟨y, -, hy⟩ := (isCompact_univ (X := Cube)).isCountablyCompact.exists_accPt_of_infinite
    (subset_univ _) hBi
  obtain ⟨β, -, hβ⟩ := hX.exists_good (fun _ : Unit ↦ Subtype.val '' B) (fun _ ↦ hBX) ⊥
  obtain ⟨x, hx, hxy⟩ := hp β y
  have h1 := (hβ ()).infinite (x := x) fun a ha ↦ by
    have h := Infinite.of_accPt
      (hy.nhds_inter ((isClopen_cyl a y).isOpen.mem_nhds (mem_cyl_self a y)))
    refine h.mono ?_
    rintro z ⟨hz, hzB⟩
    exact ⟨hzB, fun ν hν ↦ (hz ν hν).trans (hxy ν (ha ν hν)).symm⟩
  refine ⟨⟨x, hx⟩, mem_univ _, accPt_iff_nhds.mpr fun U hU ↦ ?_⟩
  obtain ⟨V, hV, hVU⟩ := (mem_nhds_subtype _ _ _).mp hU
  obtain ⟨a, ha⟩ := exists_cyl hV
  obtain ⟨_, ⟨⟨z, hz, rfl⟩, hza⟩, hzx⟩ := ((h1 a).sdiff (finite_singleton x)).nonempty
  exact ⟨z, ⟨hVU (ha hza), hz⟩, fun h ↦ hzx (congrArg Subtype.val h)⟩

/-- A hereditarily finally dense set with full countable projections is not compact. -/
public theorem HFD.not_compact {X : Set Cube} (hX : HFD X)
    (hp : ∀ (β : OmegaOne) (y : Cube), ∃ x ∈ X, ∀ ν < β, x ν = y ν) : ¬ CompactSpace X := by
  intro h
  have hcl : IsClosed X := (isCompact_iff_compactSpace.mpr h).isClosed
  have hu : X = univ := by
    refine eq_univ_of_forall fun y ↦ hcl.closure_subset (mem_closure_of_cyl fun a ↦ ?_)
    obtain ⟨β, hβ⟩ := a.finite_toSet.bddAbove
    obtain ⟨γ, hγ⟩ := exists_gt β
    obtain ⟨x, hx, hxy⟩ := hp γ y
    exact ⟨x, hx, fun ν hν ↦ hxy ν ((hβ hν).trans_lt hγ)⟩
  -- the functions with one nonzero coordinate among countably many are not finally dense
  let e := Infinite.natEmbedding OmegaOne
  let f (n : ℕ) : Cube := Pi.single (e n) 1
  have hf : Function.Injective f := fun m n h ↦ by
    by_contra hne
    have h1 := congrFun h (e m)
    simp only [f, Pi.single_eq_same] at h1
    rw [Pi.single_eq_of_ne (e.injective.ne hne)] at h1
    exact one_ne_zero h1
  obtain ⟨β, hβ⟩ := hX (range f) (hu ▸ subset_univ _) (infinite_range_of_injective hf)
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable ((countable_range e).insert β)
  obtain ⟨δ, hδ⟩ := exists_gt γ
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (hβ {δ} (fun ν hν ↦ by
    rw [Finset.mem_singleton.mp hν]
    exact (hγ (mem_insert _ _)).trans hδ.le) fun _ ↦ 1).nonempty
  have h1 := hn δ (Finset.mem_singleton_self _)
  rw [show f n δ = 0 from Pi.single_eq_of_ne
    ((hγ (mem_insert_of_mem _ (mem_range_self n))).trans_lt hδ).ne' _] at h1
  exact zero_ne_one h1

end TopologyByExample.OpenProblems.Resolved.FinallyDense
