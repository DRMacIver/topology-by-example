/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.Axioms.Independence.PFA
import TopologyByExample.OpenProblems.Resolved.ClubGaps
import TopologyByExample.Axioms.PseudoIntersectionAlephOne

/-!
# Spaces of size `ℵ₁` with a `σ`-locally countable base under PFA

Under the Proper Forcing Axiom, a regular `T₁` space of cardinality `ℵ₁` with a `σ`-locally
countable base is perfect and metacompact.

The members of the base are numbered by countable ordinals. An unbounded set of countable ordinals
with gaps in `ℵ₁` sequences gives each point `x` a neighbourhood on which one of the ordinals
bounding the numbers of the basic sets around a point is constant. A numbering of the countable
initial segments by natural numbers then distinguishes the basic sets around the points of that
neighbourhood by natural numbers.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Function Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.GapBases

open TopologyByExample.OpenProblems SetTheory ClubGaps

variable {X : Type} [TopologicalSpace X]

/-- A numbering of the members of an increasing sequence of families of sets around the points of
a space. For the points `q` of the neighbourhood `N n x`, the ordinal `d (l n x) q` is
constant. -/
structure Coding (A : ℕ → Set (Set X)) where
  /-- The level at which the ordinal is constant near `x`. -/
  l : ℕ → X → ℕ
  /-- The level is as large as we like. -/
  le_l : ∀ n x, n ≤ l n x
  /-- The neighbourhood of `x`. -/
  N : ℕ → X → Set X
  /-- It is open. -/
  isOpen_N : ∀ n x, IsOpen (N n x)
  /-- It contains `x`. -/
  mem_N : ∀ n x, x ∈ N n x
  /-- The ordinal attached to a level and a point. -/
  d : ℕ → X → OmegaOne
  /-- It is constant on the neighbourhood. -/
  d_eq : ∀ n x, ∀ q ∈ N n x, d (l n x) q = d (l n x) x
  /-- The numbering that belongs to an ordinal. -/
  code : OmegaOne → Set X → ℕ
  /-- It is injective on the sets around points with that ordinal. -/
  inj : ∀ k q q' W W', W ∈ A k → q ∈ W → W' ∈ A k → q' ∈ W' → d k q = d k q' →
    code (d k q) W = code (d k q) W' → W = W'

/-- Closed subsets are `G_δ`-sets when there is a numbering and the space is smaller than `𝔟`. -/
theorem isGδ_of_coding [RegularSpace X] {A : ℕ → Set (Set X)} (hA : Monotone A)
    (hb : IsTopologicalBasis (⋃ n, A n)) (c : Coding A)
    (hX : #X < CardinalCharacteristics.boundingNumber) {F : Set X} (hF : IsClosed F) :
    IsGδ F := by
  classical
  let P (n : ℕ) (x : X) (W : Set X) : Prop := W ∈ A n ∧ x ∈ W ∧ Disjoint (closure W) F
  let h (n : ℕ) (x : X) (l : ℕ) : ℕ :=
    if hx : ∃ W, P n x W then c.code (c.d l x) hx.choose else 0
  have hdom (n) : ∃ g : ℕ → ℕ, ∀ x, h n x ≤ᶠ[atTop] g := by
    obtain ⟨g, hg⟩ := CardinalCharacteristics.isEventuallyBounded_of_cardinal_lt
      (F := range (h n)) (Cardinal.mk_range_le.trans_lt hX)
    exact ⟨g, fun x ↦ hg _ (mem_range_self x)⟩
  choose g hg using hdom
  let E (p : ℕ × ℕ) : Set X := {x | (∃ W, P p.1 x W) ∧ ∀ l ≥ p.2, h p.1 x l ≤ g p.1 l}
  have hE (p) : Disjoint (closure (E p)) F := by
    refine disjoint_left.mpr fun y hy hyF ↦ ?_
    let m := max p.1 p.2
    let l := c.l m y
    have hml : m ≤ l := c.le_l m y
    let T : Set (Set X) := {W | ∃ x ∈ c.N m y, P p.1 x W ∧ c.code (c.d l y) W ≤ g p.1 l}
    have hT : T.Finite := by
      refine Finite.of_injOn (f := c.code (c.d l y)) (t := Iic (g p.1 l)) ?_ ?_ (finite_Iic _)
      · rintro W ⟨x, -, -, hW⟩
        exact hW
      · rintro W ⟨x, hx, hW, -⟩ W' ⟨x', hx', hW', -⟩ he
        have hd := c.d_eq m y x hx
        have hd' := c.d_eq m y x' hx'
        have hsub : A p.1 ⊆ A l := hA ((le_max_left _ _).trans hml)
        refine c.inj l x x' W W' (hsub hW.1) hW.2.1 (hsub hW'.1) hW'.2.1 (hd.trans hd'.symm) ?_
        rw [hd]
        exact he
    have hO : IsOpen (c.N m y \ ⋃ W ∈ T, closure W) :=
      (c.isOpen_N m y).sdiff (hT.isClosed_biUnion fun _ _ ↦ isClosed_closure)
    have hyO : y ∈ c.N m y \ ⋃ W ∈ T, closure W := by
      refine ⟨c.mem_N m y, fun hy' ↦ ?_⟩
      obtain ⟨W, ⟨x, -, hW, -⟩, hyW⟩ := mem_iUnion₂.mp hy'
      exact disjoint_left.mp hW.2.2 hyW hyF
    obtain ⟨x, ⟨hxN, hxT⟩, hx, hxg⟩ := mem_closure_iff.mp hy _ hO hyO
    refine hxT (mem_biUnion (x := hx.choose) ⟨x, hxN, hx.choose_spec, ?_⟩
      (subset_closure hx.choose_spec.2.1))
    have h₁ := hxg l ((le_max_right _ _).trans hml)
    simp only [h, dite_eq_left hx] at h₁
    rwa [c.d_eq m y x hxN] at h₁
  have hU : F = ⋂ p, (closure (E p))ᶜ := by
    refine Subset.antisymm (subset_iInter fun p ↦ (hE p).subset_compl_left) fun x hx ↦ ?_
    by_contra hxF
    obtain ⟨V, hV, hxV, hVF⟩ : ∃ V, IsOpen V ∧ x ∈ V ∧ Disjoint (closure V) F := by
      obtain ⟨V, hV, hcl, hVF⟩ :=
        exists_mem_nhds_isClosed_subset (hF.isOpen_compl.mem_nhds hxF)
      refine ⟨interior V, isOpen_interior, mem_interior_iff_mem_nhds.mpr hV, ?_⟩
      exact subset_compl_iff_disjoint_right.mp
        ((closure_minimal interior_subset hcl).trans hVF)
    obtain ⟨W, hW, hxW, hWV⟩ := hb.exists_subset_of_mem_open hxV hV
    obtain ⟨n, hn⟩ := mem_iUnion.mp hW
    have hP : ∃ W, P n x W := ⟨W, hn, hxW, hVF.mono_left (closure_mono hWV)⟩
    obtain ⟨a, ha⟩ := eventually_atTop.mp (hg n x)
    exact mem_iInter.mp hx (n, a) (subset_closure ⟨hP, ha⟩)
  rw [hU]
  exact IsGδ.iInter_of_isOpen fun p ↦ isClosed_closure.isOpen_compl

/-- An open cover indexed by the natural numbers can be shrunk to a point-finite one in a space
whose closed sets are `G_δ`-sets. -/
theorem exists_pointFinite_shrinking (h : ∀ F : Set X, IsClosed F → IsGδ F) {O : ℕ → Set X}
    (hO : ∀ j, IsOpen (O j)) (hc : ⋃ j, O j = univ) :
    ∃ V : ℕ → Set X, (∀ j, IsOpen (V j)) ∧ (∀ j, V j ⊆ O j) ∧ ⋃ j, V j = univ ∧
      ∀ x, {j | x ∈ V j}.Finite := by
  let K (j : ℕ) : Set X := (⋃ i ≤ j, O i)ᶜ
  have hK (j) : IsClosed (K j) :=
    (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hO i).isClosed_compl
  choose G hG hKG using fun j ↦ isGδ_iff_eq_iInter_nat.mp (h _ (hK j))
  let M (j : ℕ) : Set X := ⋂ i ≤ j, ⋂ r ≤ j, G i r
  have hM (j) : IsOpen (M j) :=
    (finite_Iic j).isOpen_biInter fun i _ ↦ (finite_Iic j).isOpen_biInter fun r _ ↦ hG i r
  have hKM (j) : K j ⊆ M j := by
    refine subset_iInter₂ fun i hi ↦ subset_iInter₂ fun r _ ↦ ?_
    refine Subset.trans ?_ ((hKG i).subset.trans (iInter_subset _ r))
    exact compl_subset_compl.mpr
      (iUnion₂_subset fun a ha ↦ subset_iUnion₂_of_subset a (ha.trans hi) Subset.rfl)
  classical
  have hcov (x) : ∃ j, x ∈ O j := mem_iUnion.mp (hc.symm.subset (mem_univ x))
  refine ⟨fun j ↦ O j ∩ {x | ∀ i, i + 1 = j → x ∈ M i}, fun j ↦ ?_, fun j ↦ inter_subset_left,
    eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · refine (hO j).inter ?_
    rcases j with _ | j
    · convert isOpen_univ (X := X) using 1
      refine eq_univ_of_forall fun x ↦ ?_
      exact fun i hi ↦ absurd hi (Nat.succ_ne_zero i)
    · convert hM j using 1
      ext x
      exact ⟨fun h ↦ h j rfl, fun h i hi ↦ Nat.succ_injective hi ▸ h⟩
  · refine mem_iUnion.mpr ⟨Nat.find (hcov x), Nat.find_spec (hcov x), fun i hi ↦ hKM i ?_⟩
    intro hx
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp hx
    have := Nat.find_min' (hcov x) hxk
    have hk' : k ≤ i := hk
    omega
  · obtain ⟨j, hj⟩ := hcov x
    have hxK : x ∉ K j := fun h ↦ h (mem_biUnion (mem_Iic.mpr le_rfl) hj)
    rw [hKG j] at hxK
    obtain ⟨r, hr⟩ := not_forall.mp fun h ↦ hxK (mem_iInter.mpr h)
    refine (finite_Iic (max j r)).subset fun k hk ↦ ?_
    by_contra hlt
    have hlt' : max j r < k := not_le.mp hlt
    obtain ⟨i, rfl⟩ : ∃ i, k = i + 1 := ⟨k - 1, by omega⟩
    refine hr (mem_iInter₂.mp (mem_iInter₂.mp (hk.2 i rfl) j ?_) r ?_)
    · have := le_max_left j r; omega
    · have := le_max_right j r; omega

/-- A space with a numbering whose closed sets are `G_δ`-sets is metacompact. -/
theorem metacompactSpace_of_coding {A : ℕ → Set (Set X)} (hA : Monotone A)
    (hb : IsTopologicalBasis (⋃ n, A n)) (c : Coding A)
    (h : ∀ F : Set X, IsClosed F → IsGδ F) : MetacompactSpace X := by
  refine ⟨fun 𝒰 h𝒰 hc ↦ ?_⟩
  have hW (x : X) : ∃ W, ∃ k, W ∈ A k ∧ x ∈ W ∧ ∃ u ∈ 𝒰, W ⊆ u := by
    obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hc.symm.subset (mem_univ x))
    obtain ⟨W, hW, hxW, hWu⟩ := hb.exists_subset_of_mem_open hx (h𝒰 u hu)
    obtain ⟨k, hk⟩ := mem_iUnion.mp hW
    exact ⟨W, k, hk, hxW, u, hu, hWu⟩
  choose W k hWk hxW u hu hWu using hW
  let key (x : X) : (ℕ × ℕ) × ℕ :=
    ((k x, c.l (k x) x), c.code (c.d (c.l (k x) x) x) (W x))
  let e : (ℕ × ℕ) × ℕ ≃ ℕ := (Nat.pairEquiv.prodCongr (Equiv.refl ℕ)).trans Nat.pairEquiv
  let G (j : ℕ) (w : Set X) : Set X := ⋃ x ∈ {x | e (key x) = j ∧ W x = w}, W x ∩ c.N (k x) x
  have hGo (j w) : IsOpen (G j w) := isOpen_biUnion fun x _ ↦
    (hb.isOpen (mem_iUnion.mpr ⟨k x, hWk x⟩)).inter (c.isOpen_N _ _)
  have hGe {j w w' q} (hq : q ∈ G j w) (hq' : q ∈ G j w') : w = w' := by
    obtain ⟨x, ⟨hx, rfl⟩, hqx⟩ := mem_iUnion₂.mp hq
    obtain ⟨y, ⟨hy, rfl⟩, hqy⟩ := mem_iUnion₂.mp hq'
    have hxy : key x = key y := e.injective (hx.trans hy.symm)
    have hk : k x = k y := congrArg (·.1.1) hxy
    have hl : c.l (k x) x = c.l (k y) y := congrArg (·.1.2) hxy
    have hcode : c.code (c.d (c.l (k x) x) x) (W x) = c.code (c.d (c.l (k y) y) y) (W y) :=
      congrArg (·.2) hxy
    have h₁ := c.d_eq _ _ q hqx.2
    have h₂ := c.d_eq _ _ q hqy.2
    rw [hl] at h₁ hcode
    have hd : c.d (c.l (k y) y) x = c.d (c.l (k y) y) y := h₁.symm.trans h₂
    refine c.inj _ x y _ _ (hA (hl ▸ c.le_l _ _) (hWk x)) (hxW x) (hA (c.le_l _ _) (hWk y))
      (hxW y) hd ?_
    rw [hcode, hd]
  obtain ⟨V, hV, hVO, hVc, hVf⟩ := exists_pointFinite_shrinking h
    (O := fun j ↦ ⋃ w, G j w) (fun j ↦ isOpen_iUnion fun w ↦ hGo j w) (eq_univ_of_forall fun x ↦
      mem_iUnion.mpr ⟨e (key x), mem_iUnion.mpr ⟨W x, mem_biUnion (x := x) ⟨rfl, rfl⟩
        ⟨hxW x, c.mem_N _ x⟩⟩⟩)
  refine ⟨range fun p : ℕ × X ↦ V p.1 ∩ G p.1 (W p.2), ?_, ?_, fun x ↦ ?_, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact (hV _).inter (hGo _ _)
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hVc.symm.subset (mem_univ x))
    obtain ⟨w, hw⟩ := mem_iUnion.mp (hVO j hj)
    obtain ⟨y, ⟨-, rfl⟩, -⟩ := mem_iUnion₂.mp hw
    exact ⟨_, ⟨(j, y), rfl⟩, hj, hw⟩
  · refine Finite.of_finite_image (f := Subtype.val) (Finite.subset ((hVf x).biUnion
      (t := fun j ↦ {v | ∃ w, v = V j ∩ G j w ∧ x ∈ G j w}) fun j _ ↦ ?_) ?_)
      Subtype.val_injective.injOn
    · refine Subsingleton.finite ?_
      rintro _ ⟨w, rfl, hw⟩ _ ⟨w', rfl, hw'⟩
      rw [hGe hw hw']
    · rintro _ ⟨⟨_, p, rfl⟩, hv, rfl⟩
      exact mem_biUnion (x := p.1) hv.1 ⟨W p.2, rfl, hv.2⟩
  · rintro _ ⟨p, rfl⟩
    refine ⟨u p.2, hu _, fun q hq ↦ ?_⟩
    obtain ⟨y, ⟨-, hy⟩, hqy⟩ := mem_iUnion₂.mp hq.2
    exact hWu p.2 (hy ▸ hqy.1)

/-- A countable set of countable ordinals has a strict upper bound. -/
theorem exists_strict_bound {S : Set OmegaOne} (hS : S.Countable) : ∃ u, ∀ x ∈ S, x < u := by
  obtain ⟨u, hu⟩ := OmegaOne.bddAbove_of_countable hS
  obtain ⟨v, hv⟩ := exists_gt u
  exact ⟨v, fun x hx ↦ (hu hx).trans_lt hv⟩

/-- The countable ordinals closed under countably many operations are unbounded. -/
theorem exists_closed_gt (h : ℕ → OmegaOne → OmegaOne) (α : OmegaOne) :
    ∃ δ, (∀ ξ < δ, ∀ m, h m ξ < δ) ∧ α < δ := by
  have hstep (β : OmegaOne) : ∃ γ, β < γ ∧ ∀ ξ ≤ β, ∀ m, h m ξ < γ := by
    obtain ⟨γ, hγ⟩ := exists_strict_bound
      (((OmegaOne.countable_Iic β).biUnion fun ξ _ ↦ countable_range fun m ↦ h m ξ).insert β)
    exact ⟨γ, hγ β (mem_insert _ _), fun ξ hξ m ↦
      hγ _ (mem_insert_of_mem _ (mem_biUnion hξ (mem_range_self m)))⟩
  choose s hs hsh using hstep
  let a : ℕ → OmegaOne := fun n ↦ s^[n] α
  have ha (n) : a (n + 1) = s (a n) := iterate_succ_apply' s n α
  let U : Set OmegaOne := {u | ∀ n, a n ≤ u}
  have hU : U.Nonempty := by
    obtain ⟨u, hu⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
    exact ⟨u, fun n ↦ hu (mem_range_self n)⟩
  let δ := wellFounded_lt.min U hU
  have hδ : ∀ n, a n ≤ δ := wellFounded_lt.min_mem U hU
  refine ⟨δ, fun ξ hξ m ↦ ?_, ?_⟩
  · obtain ⟨n, hn⟩ := not_forall.mp fun h ↦ wellFounded_lt.not_lt_min U (x := ξ) h hξ
    exact (hsh _ ξ (not_le.mp hn).le m).trans_le ((ha n).symm.trans_le (hδ (n + 1)))
  · exact (hs α).trans_le ((ha 0).symm.trans_le (hδ 1))

/-- Under the Proper Forcing Axiom, there is a numbering for each increasing sequence of locally
countable families that forms a base of a space of cardinality at most `ℵ₁`. -/
theorem nonempty_coding (hPFA : PFA) (hX : #X ≤ ℵ₁) {A : ℕ → Set (Set X)} (hA : Monotone A)
    (hl : ∀ n x, ∃ U, IsOpen U ∧ x ∈ U ∧ {W ∈ A n | (U ∩ W).Nonempty}.Countable)
    (hb : IsTopologicalBasis (⋃ n, A n)) : Nonempty (Coding A) := by
  classical
  have hpc (n x) : {W ∈ A n | x ∈ W}.Countable := by
    obtain ⟨U, -, hxU, hU⟩ := hl n x
    refine hU.mono ?_
    rintro W ⟨hW, hx⟩
    exact ⟨hW, x, hxU, hx⟩
  have hprod : #(ℕ × X) ≤ ℵ₁ := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
    exact Cardinal.mul_le_of_le (Cardinal.aleph0_le_aleph 1) (Cardinal.aleph0_le_aleph 1) hX
  -- number the members of the base by countable ordinals
  let S : Set (Set X) := {W | (∃ n, W ∈ A n) ∧ W.Nonempty}
  obtain ⟨idx, hidx⟩ : ∃ idx : Set X → OmegaOne, InjOn idx S := by
    have hsub : S ⊆ ⋃ p : ℕ × X, {W ∈ A p.1 | p.2 ∈ W} := by
      rintro W ⟨⟨n, hn⟩, x, hx⟩
      exact mem_iUnion.mpr ⟨(n, x), hn, hx⟩
    have hcard : #S ≤ #OmegaOne := by
      rw [mk_omegaOne]
      refine (Cardinal.mk_le_mk_of_subset hsub).trans ((Cardinal.mk_iUnion_le _).trans ?_)
      exact Cardinal.mul_le_of_le (Cardinal.aleph0_le_aleph 1) hprod
        (ciSup_le' fun p ↦ (hpc p.1 p.2).le_aleph0.trans (Cardinal.aleph0_le_aleph 1))
    obtain ⟨f⟩ := hcard
    exact exists_injOn_iff_injective.mpr ⟨f, f.injective⟩
  -- small basic neighbourhoods
  have hO (m x) : ∃ O, x ∈ O ∧ IsOpen O ∧ {W ∈ A m | (O ∩ W).Nonempty}.Countable ∧
      ∃ g, m ≤ g ∧ O ∈ A g := by
    obtain ⟨U, hU, hxU, hc⟩ := hl m x
    obtain ⟨O, hO, hxO, hOU⟩ := hb.exists_subset_of_mem_open hxU hU
    obtain ⟨k, hk⟩ := mem_iUnion.mp hO
    refine ⟨O, hxO, hb.isOpen hO, hc.mono ?_, max m k, le_max_left _ _,
      hA (le_max_right _ _) hk⟩
    rintro W ⟨hW, hWO⟩
    exact ⟨hW, hWO.mono (inter_subset_inter_left _ hOU)⟩
  choose O hxO hOo hOc g hmg hOg using hO
  -- a bound for the numbers of the sets that meet a small set
  have hh (m : ℕ) (N : Set X) : ∃ u, {W ∈ A m | (N ∩ W).Nonempty}.Countable →
      ∀ W ∈ A m, (N ∩ W).Nonempty → idx W < u := by
    by_cases hc : {W ∈ A m | (N ∩ W).Nonempty}.Countable
    · obtain ⟨u, hu⟩ := exists_strict_bound (hc.image idx)
      exact ⟨u, fun _ W hW hN ↦ hu _ (mem_image_of_mem _ ⟨hW, hN⟩)⟩
    · exact ⟨⊥, fun h ↦ absurd h hc⟩
  choose h hh using hh
  let H (m : ℕ) (ξ : OmegaOne) : OmegaOne :=
    if hN : ∃ N ∈ S, idx N = ξ then h m hN.choose else ⊥
  have hH (m) {N} (hN : N ∈ S) : H m (idx N) = h m N := by
    have hN' : ∃ N' ∈ S, idx N' = idx N := ⟨N, hN, rfl⟩
    simp only [H, dite_eq_left hN']
    rw [hidx hN'.choose_spec.1 hN hN'.choose_spec.2]
  -- the sequences and the set with gaps
  let lev (p : ℕ × X) (i : ℕ) : ℕ := (fun m ↦ g m p.2)^[i] p.1
  have hlev (p i) : lev p (i + 1) = g (lev p i) p.2 := iterate_succ_apply' _ _ _
  have hlev' (p i) : p.1 ≤ lev p i := by
    induction i with
    | zero => exact le_rfl
    | succ i ih => rw [hlev]; exact ih.trans (hmg _ _)
  let β (p : ℕ × X) (i : ℕ) : OmegaOne := h (lev p i) (O (lev p i) p.2)
  obtain ⟨D, hDE, hD, hgap⟩ := exists_unbounded_hasGap hPFA hprod β
    (E := {δ | ∀ ξ < δ, ∀ m, H m ξ < δ}) (exists_closed_gt H)
  choose i hi using hgap
  have hOS (m x) : O m x ∈ S := ⟨⟨_, hOg m x⟩, x, hxO m x⟩
  -- the ordinals attached to points
  let T (k : ℕ) (q : X) : Set OmegaOne := {δ ∈ D | ∀ W ∈ A k, q ∈ W → idx W < δ}
  have hT (k q) : (T k q).Nonempty := by
    obtain ⟨u, hu⟩ := exists_strict_bound ((hpc k q).image idx)
    obtain ⟨δ, hδ, hlt⟩ := hD u
    exact ⟨δ, hδ, fun W hW hq ↦ (hu _ (mem_image_of_mem _ ⟨hW, hq⟩)).trans hlt⟩
  have hTmem (p : ℕ × X) (q) (h₁ : q ∈ O (lev p (i p)) p.2) (h₂ : q ∈ O (lev p (i p + 1)) p.2)
      (δ) : δ ∈ T (lev p (i p + 1)) q ↔ δ ∈ D ∧ β p (i p + 1) < δ := by
    refine and_congr_right fun hδ ↦ ⟨fun hW ↦ hi p δ hδ ?_, fun hlt W hW hq ↦ ?_⟩
    · have := hDE hδ _ (hW _ ((hlev p (i p)).symm ▸ hOg _ _) h₁) (lev p (i p))
      rwa [hH _ (hOS _ _)] at this
    · exact (hh _ _ (hOc _ _) W hW ⟨q, h₂, hq⟩).trans hlt
  let d (k : ℕ) (q : X) : OmegaOne := wellFounded_lt.min (T k q) (hT k q)
  have hd (k q) : d k q ∈ T k q := wellFounded_lt.min_mem _ _
  have hcode (δ : OmegaOne) : ∃ f : OmegaOne → ℕ, InjOn f (Iio δ) :=
    countable_iff_exists_injOn.mp (OmegaOne.countable_Iio δ)
  choose f hf using hcode
  exact ⟨{
    l := fun n x ↦ lev (n, x) (i (n, x) + 1)
    le_l := fun n x ↦ hlev' (n, x) _
    N := fun n x ↦ O (lev (n, x) (i (n, x))) x ∩ O (lev (n, x) (i (n, x) + 1)) x
    isOpen_N := fun n x ↦ (hOo _ _).inter (hOo _ _)
    mem_N := fun n x ↦ ⟨hxO _ _, hxO _ _⟩
    d := d
    d_eq := fun n x q hq ↦ by
      have : T (lev (n, x) (i (n, x) + 1)) q = T (lev (n, x) (i (n, x) + 1)) x :=
        Set.ext fun δ ↦ (hTmem (n, x) q hq.1 hq.2 δ).trans
          (hTmem (n, x) x (hxO _ _) (hxO _ _) δ).symm
      simp only [d, this]
    code := fun δ W ↦ f δ (idx W)
    inj := fun k q q' W W' hW hq hW' hq' hdd he ↦
      hidx ⟨⟨k, hW⟩, q, hq⟩ ⟨⟨k, hW'⟩, q', hq'⟩
        (hf _ ((hd k q).2 W hW hq) (hdd ▸ (hd k q').2 W' hW' hq') he) }⟩

/-- Under the Proper Forcing Axiom, a regular space of cardinality at most `ℵ₁` with a `σ`-locally
countable base is metacompact and its closed subsets are `G_δ`-sets. -/
theorem perfect_and_metacompact (hPFA : PFA) [RegularSpace X] (hX : #X ≤ ℵ₁)
    (hB : HoustonAndNadlerContinua.HasSigmaLocallyCountableBase X) :
    (∀ F : Set X, IsClosed F → IsGδ F) ∧ MetacompactSpace X := by
  obtain ⟨B, hB, hb⟩ := hB
  let A (n : ℕ) : Set (Set X) := ⋃ k ≤ n, B k
  have hA : Monotone A := fun m n hmn ↦
    iUnion₂_subset fun k hk ↦ subset_iUnion₂_of_subset k (hk.trans hmn) Subset.rfl
  have hAB : ⋃ n, A n = ⋃ n, B n :=
    Subset.antisymm (iUnion_subset fun n ↦ iUnion₂_subset fun k _ ↦ subset_iUnion B k)
      (iUnion_mono fun n ↦ subset_iUnion₂_of_subset n le_rfl Subset.rfl)
  have hl (n x) : ∃ U, IsOpen U ∧ x ∈ U ∧ {W ∈ A n | (U ∩ W).Nonempty}.Countable := by
    choose U hU hxU hc using fun k ↦ hB k x
    refine ⟨⋂ k ∈ Iic n, U k, (finite_Iic n).isOpen_biInter fun k _ ↦ hU k,
      mem_iInter₂.mpr fun k _ ↦ hxU k, ?_⟩
    refine ((finite_Iic n).countable.biUnion fun k _ ↦ (hc k).image Subtype.val).mono ?_
    rintro W ⟨hW, y, hy, hyW⟩
    obtain ⟨k, hk, hWk⟩ := mem_iUnion₂.mp hW
    exact mem_biUnion (x := k) hk ⟨⟨W, hWk⟩, ⟨y, mem_iInter₂.mp hy k hk, hyW⟩, rfl⟩
  rw [← hAB] at hb
  obtain ⟨c⟩ := nonempty_coding hPFA hX hA hl hb
  have hbn : ℵ₁ < CardinalCharacteristics.boundingNumber :=
    (CardinalCharacteristics.aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne
      (martinsAxiomKappa_alephOne_of_pfa hPFA)).trans_le
      CardinalCharacteristics.pseudoIntersectionNumber_le_boundingNumber
  have hG : ∀ F : Set X, IsClosed F → IsGδ F := fun F hF ↦
    isGδ_of_coding hA hb c (hX.trans_lt hbn) hF
  exact ⟨hG, metacompactSpace_of_coding hA hb c hG⟩

/-- TBE-OP-2027: under the Proper Forcing Axiom there is no regular `T₁` space of cardinality `ℵ₁`
with a `σ`-locally countable base and a closed subset which is not a `G_δ`-set. -/
theorem op2027 (h : PFA) :
    ¬ HoustonAndNadlerContinua.FleissnerReedSizeAlephOneSigmaLocallyCountableNotPerfect := by
  rintro ⟨X, _, _, -, hX, hB, F, hF, hG⟩
  exact hG ((perfect_and_metacompact h hX.le hB).1 F hF)

/-- TBE-OP-2026: under the Proper Forcing Axiom, every regular `T₁` space of cardinality `ℵ₁` with
a `σ`-locally countable base is metacompact. -/
theorem op2026 (h : PFA) :
    ¬ HoustonAndNadlerContinua.FleissnerReedSizeAlephOneSigmaLocallyCountableNotMetacompact := by
  rintro ⟨X, _, _, -, hX, hB, hM⟩
  exact hM (perfect_and_metacompact h hX.le hB).2

end TopologyByExample.OpenProblems.Resolved.GapBases
