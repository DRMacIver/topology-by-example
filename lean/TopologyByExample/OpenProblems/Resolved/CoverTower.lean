/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import TopologyByExample.OpenProblems.Resolved.SquareRootCovers
import TopologyByExample.Theorems.IrreducibleBetween
import Mathlib.Tactic
import Mathlib.Topology.Separation.Connected

/-!
# Open images of indecomposable continua

Let `Y` be a compact connected Hausdorff space with a countable base which is flexible: every
nonempty open set supports a map to the circle which is not a square. We construct a continuum
`X ⊆ Y × (ℕ → Circle)` whose projection to `Y` is open and surjective and in which every
subcontinuum with interior points is the whole space.

The space `X` is the limit of a sequence of double covers `Z₀ = Y`, `Z₁`, `Z₂`, …, where
`Zₙ₊₁ → Zₙ` is given by the square roots of a map `aₙ` which is `1` outside a small open set, and
every basic open set is used infinitely often. If a proper subcontinuum `W` of `X` had an interior
point, there would be arbitrarily large `n` for which `aₙ` is `1` on the image of `W`. The `n`-th
coordinate takes only the values `1` and `-1` on `W`, and takes both of them if `n` is large, as
`W` has an interior point. This contradicts the connectedness of `W`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OpenImagesOfIndecomposables

variable {Y : Type*}

/-- Replace all coordinates from the `n`-th on by `1`. -/
private noncomputable def tr (n : ℕ) (k : Y × (ℕ → Circle)) : Y × (ℕ → Circle) :=
  (k.1, fun i ↦ if i < n then k.2 i else 1)

private theorem tr_fst (n : ℕ) (k : Y × (ℕ → Circle)) : (tr n k).1 = k.1 := rfl

private theorem tr_of_lt {n i : ℕ} (h : i < n) (k : Y × (ℕ → Circle)) : (tr n k).2 i = k.2 i :=
  ite_eq_left h

private theorem tr_eq_iff {n : ℕ} {k k' : Y × (ℕ → Circle)} :
    tr n k = tr n k' ↔ k.1 = k'.1 ∧ ∀ i < n, k.2 i = k'.2 i := by
  constructor
  · intro h
    refine ⟨show (tr n k).1 = (tr n k').1 by rw [h], fun i hi ↦ ?_⟩
    rw [← tr_of_lt hi k, h, tr_of_lt hi]
  · rintro ⟨h1, h2⟩
    refine Prod.ext h1 (funext fun i ↦ ?_)
    by_cases h : i < n
    · rw [tr_of_lt h, tr_of_lt h, h2 i h]
    · exact (ite_eq_right h).trans (ite_eq_right h).symm

private theorem tr_tr {m n : ℕ} (h : m ≤ n) (k : Y × (ℕ → Circle)) : tr m (tr n k) = tr m k :=
  tr_eq_iff.2 ⟨rfl, fun _ hi ↦ tr_of_lt (hi.trans_le h) k⟩

private theorem tr_tr' {m n : ℕ} (h : m ≤ n) (k : Y × (ℕ → Circle)) : tr n (tr m k) = tr m k := by
  refine Prod.ext rfl (funext fun i ↦ ?_)
  by_cases hi : i < n
  · exact tr_of_lt hi _
  · exact (ite_eq_right hi).trans (ite_eq_right fun h' ↦ hi (h'.trans_le h)).symm

private theorem tr_update (n : ℕ) (k : Y × (ℕ → Circle)) (w : Circle) :
    tr n (k.1, update k.2 n w) = tr n k :=
  tr_eq_iff.2 ⟨rfl, fun _ hi ↦ update_of_ne hi.ne _ _⟩

private theorem tr_succ_update {n : ℕ} {k : Y × (ℕ → Circle)} (h : tr n k = k) (w : Circle) :
    tr (n + 1) (k.1, update k.2 n w) = (k.1, update k.2 n w) := by
  refine Prod.ext rfl (funext fun i ↦ ?_)
  by_cases hi : i < n + 1
  · exact tr_of_lt hi _
  · refine (ite_eq_right hi).trans ?_
    have h1 : i ≠ n := by lia
    change 1 = update k.2 n w i
    rw [update_of_ne h1, ← h]
    exact (ite_eq_right (by lia)).symm

variable [TopologicalSpace Y]

private theorem continuous_tr (n : ℕ) : Continuous (tr n : Y × (ℕ → Circle) → _) := by
  refine continuous_fst.prodMk (continuous_pi fun i ↦ ?_)
  by_cases h : i < n
  · simp only [h, ite_true]
    fun_prop
  · simp only [h, ite_false]
    fun_prop

/-- Every point has small neighbourhoods which depend on finitely many coordinates. -/
private theorem exists_cylinder {U : Set (Y × (ℕ → Circle))} (hU : IsOpen U)
    {x : Y × (ℕ → Circle)} (hx : x ∈ U) :
    ∃ (N : ℕ) (O : Set (Y × (ℕ → Circle))), IsOpen O ∧ x ∈ O ∧ O ⊆ U ∧
      ∀ n ≥ N, ∀ k k', tr n k = tr n k' → k ∈ O → k' ∈ O := by
  obtain ⟨A, B, hA, hB, h1, h2, hAB⟩ := isOpen_prod_iff.1 hU x.1 x.2 hx
  obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.1 hB x.2 h2
  refine ⟨I.sup id + 1, A ×ˢ (I : Set ℕ).pi u,
    hA.prod (isOpen_set_pi I.finite_toSet fun i hi ↦ (hu i hi).1),
    ⟨h1, fun i hi ↦ (hu i hi).2⟩, fun k hk ↦ hAB ⟨hk.1, hI hk.2⟩, fun n hn k k' h hk ↦ ?_⟩
  obtain ⟨h3, h4⟩ := tr_eq_iff.1 h
  refine ⟨h3 ▸ hk.1, fun i hi ↦ ?_⟩
  rw [← h4 i (lt_of_lt_of_le (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)) hn)]
  exact hk.2 i hi

/-! ### One step -/

/-- The double cover of a subset of `Y × (ℕ → Circle)`, with the square root as `n`-th
coordinate. -/
private def Next (n : ℕ) (S : Set (Y × (ℕ → Circle))) (a : C(S, Circle)) :
    Set (Y × (ℕ → Circle)) :=
  {k | tr (n + 1) k = k ∧ ∃ h : tr n k ∈ S, k.2 n ^ 2 = a ⟨tr n k, h⟩}

/-- The properties of the stages of the construction. -/
private structure Stage (n : ℕ) (S : Set (Y × (ℕ → Circle))) : Prop where
  isClosed : IsClosed S
  tr_eq : ∀ k ∈ S, tr n k = k
  connected : ConnectedSpace S
  flexible : Flexible S
  isOpen_image : ∀ U : Set (Y × (ℕ → Circle)), IsOpen U → IsOpen (Prod.fst '' (U ∩ S))

private theorem Stage.zero (hY : Flexible Y) [ConnectedSpace Y] :
    Stage 0 {k : Y × (ℕ → Circle) | k.2 = fun _ ↦ 1} := by
  let e : Y ≃ₜ {k : Y × (ℕ → Circle) | k.2 = fun _ ↦ 1} :=
    { toFun := fun y ↦ ⟨(y, fun _ ↦ 1), rfl⟩
      invFun := fun k ↦ k.val.1
      left_inv := fun _ ↦ rfl
      right_inv := fun k ↦ Subtype.ext (Prod.ext rfl k.property.symm)
      continuous_toFun := by
        refine Continuous.subtype_mk ?_ _
        fun_prop
      continuous_invFun := by fun_prop }
  refine ⟨isClosed_eq continuous_snd continuous_const, fun k hk ↦ ?_, ?_, hY.of_homeomorph e,
    fun U hU ↦ ?_⟩
  · have hk : k.2 = fun _ ↦ 1 := hk
    exact Prod.ext rfl (by
      rw [hk]
      funext i
      change (if i < 0 then k.2 i else 1) = 1
      exact ite_eq_right (Nat.not_lt_zero i))
  · exact e.surjective.connectedSpace e.continuous
  · have h : Prod.fst '' (U ∩ {k : Y × (ℕ → Circle) | k.2 = fun _ ↦ 1}) =
        (fun y : Y ↦ (y, fun _ : ℕ ↦ (1 : Circle))) ⁻¹' U := ?_
    · rw [h]
      exact hU.preimage (by fun_prop)
    ext y
    constructor
    · rintro ⟨⟨y, w⟩, ⟨h1, h2⟩, rfl⟩
      have h2 : w = fun _ ↦ 1 := h2
      subst h2
      exact h1
    · exact fun h ↦ ⟨_, ⟨h, rfl⟩, rfl⟩

private theorem Stage.next [CompactSpace Y] [T2Space Y] {n : ℕ} {S : Set (Y × (ℕ → Circle))}
    (hS : Stage n S) {a : C(S, Circle)} (ha : ¬ ∃ b : C(S, Circle), ∀ z, b z ^ 2 = a z) :
    Stage (n + 1) (Next n S a) := by
  have hSc : CompactSpace S := isCompact_iff_compactSpace.1 hS.isClosed.isCompact
  have hSn := hS.connected
  let e : Cover a ≃ₜ Next n S a :=
    { toFun := fun p ↦ ⟨(p.val.1.val.1, update p.val.1.val.2 n p.val.2), by
        have h := hS.tr_eq _ p.val.1.property
        refine ⟨tr_succ_update h _, ?_⟩
        have h1 := (tr_update n p.val.1.val p.val.2).trans h
        refine ⟨by rw [h1]; exact p.val.1.property, ?_⟩
        have h2 : p.val.2 ^ 2 = a p.val.1 := p.property
        simp only [update_self, h1, h2]⟩
      invFun := fun k ↦ ⟨(⟨tr n k.val, k.property.2.choose⟩, k.val.2 n),
        k.property.2.choose_spec⟩
      left_inv := fun p ↦ by
        refine Subtype.ext (Prod.ext (Subtype.ext ?_) (update_self _ _ _))
        exact (tr_update n p.val.1.val p.val.2).trans (hS.tr_eq _ p.val.1.property)
      right_inv := fun k ↦ by
        refine Subtype.ext ?_
        change (k.val.1, update (tr n k.val).2 n (k.val.2 n)) = k.val
        have h : (k.val.1, update (tr n k.val).2 n (k.val.2 n)) = tr (n + 1) k.val := by
          refine Prod.ext rfl (funext fun i ↦ ?_)
          change update (tr n k.val).2 n (k.val.2 n) i = _
          rcases eq_or_ne i n with rfl | hi
          · rw [update_self, tr_of_lt i.lt_succ_self]
          · rw [update_of_ne hi]
            by_cases h' : i < n
            · rw [tr_of_lt h', tr_of_lt (h'.trans n.lt_succ_self)]
            · exact (ite_eq_right h').trans (ite_eq_right (by lia)).symm
        exact h.trans k.property.1
      continuous_toFun := by
        refine Continuous.subtype_mk ?_ _
        refine Continuous.prodMk (by fun_prop) ?_
        exact Continuous.update (by fun_prop) n (by fun_prop)
      continuous_invFun := by
        refine Continuous.subtype_mk ?_ _
        refine Continuous.prodMk ?_ (by fun_prop)
        refine Continuous.subtype_mk ?_ _
        exact (continuous_tr n).comp continuous_subtypeVal }
  refine ⟨?_, fun k hk ↦ hk.1, ?_, (hS.flexible.cover a).of_homeomorph e, fun U hU ↦ ?_⟩
  · have h1 : CompactSpace (Cover a) := isCompact_iff_compactSpace.1 (isClosed_cover a).isCompact
    have h2 : CompactSpace (Next n S a) := e.compactSpace
    exact (isCompact_iff_compactSpace.2 h2).isClosed
  · have := connectedSpace_cover ha
    exact e.surjective.connectedSpace e.continuous
  · have h1 : IsOpen ((fun p : Cover a ↦ p.val.1) '' (e ⁻¹' (Subtype.val ⁻¹' U))) :=
      isOpenMap_fst a _ ((hU.preimage continuous_subtypeVal).preimage e.continuous)
    obtain ⟨V, hV, hVU⟩ := isOpen_induced_iff.1 h1
    convert! hS.isOpen_image V hV using 1
    ext y
    constructor
    · rintro ⟨k, ⟨hkU, hk⟩, rfl⟩
      have h2 : (e.symm ⟨k, hk⟩).val.1 ∈ Subtype.val ⁻¹' V := by
        rw [hVU]
        refine ⟨_, ?_, rfl⟩
        change (e (e.symm ⟨k, hk⟩)).val ∈ U
        rw [e.apply_symm_apply]
        exact hkU
      exact ⟨tr n k, ⟨h2, hk.2.choose⟩, rfl⟩
    · rintro ⟨z, ⟨hzV, hz⟩, rfl⟩
      have h2 : (⟨z, hz⟩ : S) ∈ Subtype.val ⁻¹' V := hzV
      rw [hVU] at h2
      obtain ⟨p, hp, hpz⟩ := h2
      have hpz : p.val.1 = ⟨z, hz⟩ := hpz
      refine ⟨(e p).val, ⟨hp, (e p).property⟩, ?_⟩
      change p.val.1.val.1 = z.1
      rw [hpz]

/-! ### The tower -/

/-- The relation between consecutive stages. -/
private def Step (n : ℕ) (B S S' : Set (Y × (ℕ → Circle))) : Prop :=
  ∃ a : C(S, Circle), ((B ∩ S).Nonempty → ∀ z : S, z.val ∉ B → a z = 1) ∧ S' = Next n S a

private theorem exists_tower [CompactSpace Y] [T2Space Y] [ConnectedSpace Y] (hY : Flexible Y)
    (B : ℕ → Set (Y × (ℕ → Circle))) (hB : ∀ n, IsOpen (B n)) :
    ∃ Z : ℕ → Set (Y × (ℕ → Circle)), Z 0 = {k | k.2 = fun _ ↦ 1} ∧
      (∀ n, Stage n (Z n)) ∧ ∀ n, Step n (B n) (Z n) (Z (n + 1)) := by
  have key (n : ℕ) (S : {S : Set (Y × (ℕ → Circle)) // Stage n S}) :
      ∃ S' : {S : Set (Y × (ℕ → Circle)) // Stage (n + 1) S}, Step n (B n) S.val S'.val := by
    have hS := S.property
    have := hS.connected
    by_cases h : (B n ∩ S.val).Nonempty
    · obtain ⟨k, hk, hkS⟩ := h
      obtain ⟨a, ha, hb⟩ := hS.flexible (Subtype.val ⁻¹' B n)
        ((hB n).preimage continuous_subtypeVal) ⟨⟨k, hkS⟩, hk⟩
      exact ⟨⟨_, hS.next hb⟩, a, fun _ z hz ↦ ha z hz, rfl⟩
    · obtain ⟨a, -, hb⟩ := hS.flexible univ isOpen_univ univ_nonempty
      exact ⟨⟨_, hS.next hb⟩, a, fun h' ↦ (h h').elim, rfl⟩
  choose F hF using key
  let Z (n : ℕ) : {S : Set (Y × (ℕ → Circle)) // Stage n S} :=
    Nat.rec (motive := fun n ↦ {S : Set (Y × (ℕ → Circle)) // Stage n S})
      ⟨_, Stage.zero hY⟩ (fun n S ↦ F n S) n
  exact ⟨fun n ↦ (Z n).val, rfl, fun n ↦ (Z n).property, fun n ↦ hF n (Z n)⟩

section Limit

variable {B Z : ℕ → Set (Y × (ℕ → Circle))}

private theorem Step.tr_mem {n : ℕ} {B S S' : Set (Y × (ℕ → Circle))} (h : Step n B S S')
    {k : Y × (ℕ → Circle)} (hk : k ∈ S') : tr n k ∈ S := by
  obtain ⟨a, -, rfl⟩ := h
  exact hk.2.choose

private theorem antitone_stages (hs : ∀ n, Step n (B n) (Z n) (Z (n + 1))) :
    Antitone fun n ↦ {k | tr n k ∈ Z n} := by
  refine antitone_nat_of_succ_le fun n k hk ↦ ?_
  have h : tr n (tr (n + 1) k) ∈ Z n := (hs n).tr_mem hk
  rwa [tr_tr n.le_succ] at h

variable [CompactSpace Y] [T2Space Y]

private theorem exists_lift (hZ : ∀ n, Stage n (Z n))
    (hs : ∀ n, Step n (B n) (Z n) (Z (n + 1))) {m : ℕ} {z : Y × (ℕ → Circle)} (hz : z ∈ Z m) :
    ∃ x, (∀ n, tr n x ∈ Z n) ∧ tr m x = z := by
  have h1 (j : ℕ) : ∃ z' ∈ Z (m + j), tr m z' = z := by
    induction j with
    | zero => exact ⟨z, hz, (hZ m).tr_eq z hz⟩
    | succ j ih =>
      obtain ⟨z', hz', h⟩ := ih
      obtain ⟨a, -, h2⟩ := hs (m + j)
      obtain ⟨w, hw⟩ := exists_sq (a ⟨z', hz'⟩)
      have h3 := (hZ (m + j)).tr_eq z' hz'
      have h4 := (tr_update (m + j) z' w).trans h3
      refine ⟨(z'.1, update z'.2 (m + j) w), ?_, ?_⟩
      · rw [← Nat.add_assoc, h2]
        refine ⟨tr_succ_update h3 w, by rw [h4]; exact hz', ?_⟩
        simp only [update_self, h4, hw]
      · rw [← h, ← tr_tr (Nat.le_add_right m j), h4]
  have hcl (n : ℕ) : IsClosed {k | tr n k ∈ Z n} := (hZ n).isClosed.preimage (continuous_tr n)
  have hcl' : IsClosed {k : Y × (ℕ → Circle) | tr m k = z} :=
    isClosed_eq (continuous_tr m) continuous_const
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun j ↦ {k | tr (m + j) k ∈ Z (m + j)} ∩ {k | tr m k = z})
    (fun j ↦ inter_subset_inter_left _ (antitone_stages hs (Nat.le_succ (m + j))))
    (fun j ↦ by
      obtain ⟨z', h2, h3⟩ := h1 j
      refine ⟨z', ?_, h3⟩
      change tr (m + j) z' ∈ Z (m + j)
      rwa [(hZ _).tr_eq z' h2])
    ((hcl _).inter hcl').isCompact fun j ↦ (hcl _).inter hcl'
  have hx := mem_iInter.1 hx
  exact ⟨x, fun n ↦ antitone_stages hs (Nat.le_add_left n m) (hx n).1, (hx 0).2⟩

private theorem isPreconnected_limit (hZ : ∀ n, Stage n (Z n))
    (hs : ∀ n, Step n (B n) (Z n) (Z (n + 1))) :
    IsPreconnected {x : Y × (ℕ → Circle) | ∀ n, tr n x ∈ Z n} := by
  have h1 (n : ℕ) : IsPreconnected {k | tr n k ∈ Z n} := by
    have := (hZ n).connected
    let g (p : Z n × (ℕ → Circle)) : Y × (ℕ → Circle) :=
      (p.1.val.1, fun i ↦ if i < n then p.1.val.2 i else p.2 i)
    have hg : Continuous g := by
      refine Continuous.prodMk (by fun_prop) (continuous_pi fun i ↦ ?_)
      by_cases h : i < n
      · simp only [h, ite_true]
        fun_prop
      · simp only [h, ite_false]
        fun_prop
    have h3 : {k | tr n k ∈ Z n} = range g := ?_
    · rw [h3]
      exact isPreconnected_range hg
    ext k
    constructor
    · refine fun hk ↦ ⟨(⟨_, hk⟩, k.2), Prod.ext rfl (funext fun i ↦ ?_)⟩
      by_cases h : i < n
      · exact (ite_eq_left h : (g (⟨_, hk⟩, k.2)).2 i = (tr n k).2 i).trans (tr_of_lt h k)
      · exact ite_eq_right h
    · rintro ⟨p, rfl⟩
      have h2 : tr n (g p) = tr n p.1.val := tr_eq_iff.2 ⟨rfl, fun i hi ↦ ite_eq_left hi⟩
      change tr n (g p) ∈ Z n
      rw [h2, (hZ n).tr_eq _ p.1.property]
      exact p.1.property
  have h2 := isPreconnected_iInter_of_directed
    (fun n ↦ (hZ n).isClosed.preimage (continuous_tr n)) h1 (antitone_stages hs).directed_ge
  rw [ofPred_forall]
  exact h2

private theorem isOpen_image_limit (hZ : ∀ n, Stage n (Z n))
    (hs : ∀ n, Step n (B n) (Z n) (Z (n + 1))) {U : Set (Y × (ℕ → Circle))} (hU : IsOpen U) :
    IsOpen (Prod.fst '' (U ∩ {x : Y × (ℕ → Circle) | ∀ n, tr n x ∈ Z n})) := by
  refine isOpen_iff_mem_nhds.2 ?_
  rintro _ ⟨x, ⟨hxU, hx⟩, rfl⟩
  obtain ⟨N, O, hO, hxO, hOU, hN⟩ := exists_cylinder hU hxU
  refine Filter.mem_of_superset (((hZ N).isOpen_image O hO).mem_nhds
    ⟨tr N x, ⟨hN N le_rfl _ _ (tr_tr le_rfl x).symm hxO, hx N⟩, rfl⟩) ?_
  rintro _ ⟨z, ⟨hzO, hz⟩, rfl⟩
  obtain ⟨x', hx', h⟩ := exists_lift hZ hs hz
  refine ⟨x', ⟨hOU (hN N le_rfl z x' ?_ hzO), hx'⟩, ?_⟩
  · rw [h, (hZ N).tr_eq z hz]
  · exact show (tr N x').1 = z.1 by rw [h]

private theorem subset_of_interior (hZ : ∀ n, Stage n (Z n))
    (hs : ∀ n, Step n (B n) (Z n) (Z (n + 1)))
    (hB : ∀ (U : Set (Y × (ℕ → Circle))), IsOpen U → ∀ x ∈ U, ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧
      ∀ N, ∃ n ≥ N, B n = V)
    {W : Set (Y × (ℕ → Circle))} (hWc : IsClosed W) (hW : IsPreconnected W)
    (hWX : ∀ x ∈ W, ∀ n, tr n x ∈ Z n) {O : Set (Y × (ℕ → Circle))} (hO : IsOpen O)
    {x₂ : Y × (ℕ → Circle)} (hx₂ : ∀ n, tr n x₂ ∈ Z n) (hx₂O : x₂ ∈ O)
    (hOW : ∀ x ∈ O, (∀ n, tr n x ∈ Z n) → x ∈ W) (x₁ : Y × (ℕ → Circle))
    (hx₁ : ∀ n, tr n x₁ ∈ Z n) : x₁ ∈ W := by
  by_contra hx₁W
  obtain ⟨N₁, O₁, hO₁, hxO₁, hOW₁, hN₁⟩ := exists_cylinder hWc.isOpen_compl hx₁W
  obtain ⟨V, hVO, hV, hxV, hBV⟩ := hB O₁ hO₁ x₁ hxO₁
  obtain ⟨N₃, O₃, hO₃, hxO₃, hOV, hN₃⟩ := exists_cylinder hV hxV
  obtain ⟨N₂, O₂, hO₂, hxO₂, hOO, hN₂⟩ := exists_cylinder hO hx₂O
  obtain ⟨m, hm, hmV⟩ := hBV (max N₁ (max N₂ N₃))
  have hm₁ : N₁ ≤ m := (le_max_left _ _).trans hm
  have hm₂ : N₂ ≤ m := (le_max_left _ _).trans ((le_max_right _ _).trans hm)
  have hm₃ : N₃ ≤ m := (le_max_right _ _).trans ((le_max_right _ _).trans hm)
  obtain ⟨a, ha, hZm⟩ := hs m
  rw [hmV] at ha
  have ha := ha ⟨tr m x₁, hOV (hN₃ m hm₃ _ _ (tr_tr le_rfl x₁).symm hxO₃), hx₁ m⟩
  -- the square of the `m`-th coordinate
  have hsq {x : Y × (ℕ → Circle)} (hx : ∀ n, tr n x ∈ Z n) :
      x.2 m ^ 2 = a ⟨tr m x, hx m⟩ := by
    have h1 := hx (m + 1)
    rw [hZm] at h1
    obtain ⟨-, h2, h3⟩ := h1
    rw [tr_of_lt m.lt_succ_self] at h3
    rw [h3]
    congr 2
    exact tr_tr m.le_succ x
  have hW1 (x) (hx : x ∈ W) : x.2 m = 1 ∨ x.2 m = -1 := by
    refine eq_or_eq_neg ?_
    rw [hsq (hWX x hx), one_pow]
    refine ha _ fun h ↦ hOW₁ (hN₁ m hm₁ _ x (tr_tr le_rfl x) (hVO h)) hx
  -- another point of `W`
  obtain ⟨x₃, hx₃, h₃⟩ : ∃ x₃ ∈ W, x₃.2 m = -x₂.2 m := by
    have h1 : (x₂.1, update (tr m x₂).2 m (-x₂.2 m)) ∈ Z (m + 1) := by
      rw [hZm]
      have h4 : tr m (x₂.1, update (tr m x₂).2 m (-x₂.2 m)) = tr m x₂ :=
        (tr_update m (tr m x₂) (-x₂.2 m)).trans (tr_tr le_rfl x₂)
      refine ⟨tr_succ_update (k := tr m x₂) (tr_tr le_rfl x₂) _, by rw [h4]; exact hx₂ m, ?_⟩
      have h5 : ((x₂.1, update (tr m x₂).2 m (-x₂.2 m)) : Y × (ℕ → Circle)).2 m = -x₂.2 m :=
        update_self _ _ _
      rw [h5, neg_sq, hsq hx₂]
      congr 2
      exact h4.symm
    obtain ⟨x₃, hx₃, h⟩ := exists_lift hZ hs h1
    refine ⟨x₃, hOW x₃ (hOO (hN₂ m hm₂ x₂ x₃ ?_ hxO₂)) hx₃, ?_⟩
    · rw [← tr_tr m.le_succ x₃, h]
      exact ((tr_update m (tr m x₂) (-x₂.2 m)).trans (tr_tr le_rfl x₂)).symm
    · rw [← tr_of_lt m.lt_succ_self x₃, h]
      exact update_self _ _ _
  have hx₂W := hOW x₂ hx₂O hx₂
  have h4 : IsPreconnected ((fun x : Y × (ℕ → Circle) ↦ x.2 m) '' W) :=
    hW.image _ (by fun_prop)
  refine IsPreconnected.infinite_of_nontrivial h4 ⟨_, ⟨x₃, hx₃, rfl⟩, _, ⟨x₂, hx₂W, rfl⟩, ?_⟩ ?_
  · change x₃.2 m ≠ x₂.2 m
    rw [h₃]
    exact neg_ne_self _
  · refine (toFinite ({1, -1} : Set Circle)).subset ?_
    rintro _ ⟨x, hx, rfl⟩
    exact hW1 x hx

end Limit

/-- A flexible continuum with a countable base is the image, under an open continuous map, of a
continuum in which every subcontinuum with interior points is the whole space. -/
public theorem exists_cover [CompactSpace Y] [T2Space Y] [ConnectedSpace Y]
    [SecondCountableTopology Y] (hY : Flexible Y) :
    ∃ X : Set (Y × (ℕ → Circle)), IsClosed X ∧ ConnectedSpace X ∧
      Surjective (fun x : X ↦ x.val.1) ∧ IsOpenMap (fun x : X ↦ x.val.1) ∧
      ∀ W : Set X, IsCompact W → IsPreconnected W → (interior W).Nonempty → W = univ := by
  obtain ⟨b, hb⟩ := exists_countable_basis (Y × (ℕ → Circle))
  obtain ⟨hbc, -, hb⟩ := hb
  have hbn : b.Nonempty := by
    obtain ⟨V, hV, -⟩ := hb.exists_subset_of_mem_open
      (mem_univ (Classical.arbitrary Y, fun _ ↦ 1)) isOpen_univ
    exact ⟨V, hV⟩
  obtain ⟨B, hB⟩ := hbc.exists_eq_range hbn
  obtain ⟨Z, hZ0, hZ, hs⟩ := exists_tower hY (fun n ↦ B (Nat.unpair n).1)
    fun n ↦ hb.isOpen (hB ▸ mem_range_self _)
  have hB' (U : Set (Y × (ℕ → Circle))) (hU : IsOpen U) (x) (hx : x ∈ U) :
      ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ ∀ N, ∃ n ≥ N, B (Nat.unpair n).1 = V := by
    obtain ⟨V, hV, hxV, hVU⟩ := hb.exists_subset_of_mem_open hx hU
    have hVo := hb.isOpen hV
    rw [hB] at hV
    obtain ⟨j, rfl⟩ := hV
    exact ⟨_, hVU, hVo, hxV, fun N ↦ ⟨Nat.pair j N, Nat.right_le_pair j N, by
      rw [Nat.unpair_pair]⟩⟩
  have hsurj (y : Y) : ∃ x : Y × (ℕ → Circle), (∀ n, tr n x ∈ Z n) ∧ x.1 = y := by
    obtain ⟨x, hx, h⟩ := exists_lift hZ hs (m := 0) (z := (y, fun _ ↦ 1)) (hZ0 ▸ rfl)
    exact ⟨x, hx, congrArg Prod.fst h⟩
  refine ⟨{x | ∀ n, tr n x ∈ Z n}, ?_, ?_, fun y ↦ ?_, fun U hU ↦ ?_, fun W hWc hW hWi ↦ ?_⟩
  · rw [ofPred_forall]
    exact isClosed_iInter fun n ↦ (hZ n).isClosed.preimage (continuous_tr n)
  · obtain ⟨x, hx, -⟩ := hsurj (Classical.arbitrary Y)
    exact isConnected_iff_connectedSpace.1 ⟨⟨x, hx⟩, isPreconnected_limit hZ hs⟩
  · obtain ⟨x, hx, h⟩ := hsurj y
    exact ⟨⟨x, hx⟩, h⟩
  · obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.1 hU
    convert! isOpen_image_limit hZ hs hU' using 1
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x.val, ⟨hx, x.property⟩, rfl⟩
    · rintro ⟨x, ⟨hx, hxX⟩, rfl⟩
      exact ⟨⟨x, hxX⟩, hx, rfl⟩
  · obtain ⟨x₂, hx₂⟩ := hWi
    obtain ⟨O, hO, hOW⟩ := isOpen_induced_iff.1 (isOpen_interior (s := W))
    have hx₂O : x₂.val ∈ O := by
      have h : x₂ ∈ Subtype.val ⁻¹' O := hOW ▸ hx₂
      exact h
    refine eq_univ_of_forall fun x₁ ↦ ?_
    obtain ⟨x, hx, h⟩ := subset_of_interior hZ hs hB'
      (hWc.image continuous_subtypeVal).isClosed (hW.image _ continuous_subtypeVal.continuousOn)
      (by rintro _ ⟨x, -, rfl⟩; exact x.property) hO x₂.property hx₂O
      (fun x hxO hx ↦ ⟨⟨x, hx⟩, interior_subset (hOW ▸ hxO), rfl⟩) x₁.val x₁.property
    exact Subtype.ext h ▸ hx

end TopologyByExample.OpenProblems.Resolved.OpenImagesOfIndecomposables
