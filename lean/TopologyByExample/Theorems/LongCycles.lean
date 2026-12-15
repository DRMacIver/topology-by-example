/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.ClopenTranslationSwap
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Logic.Equiv.Fin.Rotate
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Long cycles on second countable totally separated spaces

Consider an uncountable homogeneous space with a countable base. Choose maps hᵧ
carrying a fixed point x to each y. For a basic neighbourhood B of y, record basic
open sets D and E with y ∈ D ⊆ hᵧ(E) ⊆ B. There is a point p for which every
neighbourhood contains infinitely many points sharing any finite part of its record.

Total separation gives a descending sequence of clopen neighbourhoods meeting
only at p. We choose them so that each successive difference contains many
points with matching records. Inside a difference, permute disjoint clopen
copies of one neighbourhood of x by the maps h_z ∘ hᵧ⁻¹. The matching records
ensure continuity at p in both directions. Using longer and longer cycles
gives a homeomorphism of infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.HomeoGroups

namespace LongCycles

variable {X : Type*} [TopologicalSpace X]

private theorem matching [Uncountable X] (B : ℕ → Set X)
    (hb : IsTopologicalBasis (range B)) (code : ℕ → X → ℕ × ℕ) :
    ∃ p : X, ∀ n : ℕ, ∀ U ∈ 𝓝 p,
      {y | y ∈ U ∧ ∀ i ≤ n, code i y = code i p}.Infinite := by
  let cell (n j : ℕ) (c : Fin (n + 1) → ℕ × ℕ) :=
    {y | y ∈ B j ∧ ∀ i : Fin (n + 1), code i y = c i}
  let small (s : Set X) := {y | y ∈ s ∧ s.Finite}
  have sm (s : Set X) : (small s).Countable := by
    by_cases h : s.Finite
    · exact h.countable.mono fun _ hy ↦ hy.1
    · simp [small, h]
  have hc : (⋃ n, ⋃ j, ⋃ c, small (cell n j c)).Countable :=
    countable_iUnion fun _ ↦ countable_iUnion fun _ ↦ countable_iUnion fun _ ↦ sm _
  obtain ⟨p, _, hp⟩ := not_subset.mp (fun h ↦ not_countable_univ (hc.mono h))
  refine ⟨p, fun n U hU hn ↦ hp ?_⟩
  obtain ⟨_, ⟨j, rfl⟩, hj, hsub⟩ := hb.mem_nhds_iff.mp hU
  refine mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨j, mem_iUnion.mpr
    ⟨fun i ↦ code i p, ⟨hj, fun _ ↦ rfl⟩, hn.subset ?_⟩⟩⟩
  exact fun _ hy ↦ ⟨hsub hy.1, fun i hi ↦ hy.2 ⟨i, Nat.lt_succ_of_le hi⟩⟩

private theorem controls [Uncountable X] (B : ℕ → Set X)
    (hb : IsTopologicalBasis (range B)) (x : X) (h : X → X ≃ₜ X) (hx : ∀ y, h y x = y) :
    ∃ (p : X) (S : ℕ → Set X) (D : ℕ → Set X),
      (∀ n, ∀ U ∈ 𝓝 p, (U ∩ S n).Infinite) ∧
      (∀ i, p ∈ B i → D i ∈ 𝓝 p) ∧
      ∀ n i, i ≤ n → p ∈ B i → ∀ y ∈ S n, ∀ z ∈ S n,
        ∀ w ∈ D i, h z ((h y).symm w) ∈ B i := by
  have pick (i : ℕ) (y : X) : ∃ c : ℕ × ℕ, y ∈ B i →
      y ∈ B c.1 ∧ MapsTo (h y).symm (B c.1) (B c.2) ∧ MapsTo (h y) (B c.2) (B i) := by
    by_cases hy : y ∈ B i
    · have hv := (hb.isOpen (mem_range_self i)).mem_nhds hy
      obtain ⟨_, ⟨k, rfl⟩, hk, hk'⟩ := hb.mem_nhds_iff.mp
        ((h y).continuous.continuousAt (x := x) (by rwa [hx]))
      obtain ⟨_, ⟨j, rfl⟩, hj, hj'⟩ := hb.mem_nhds_iff.mp
        ((h y).symm.continuous.continuousAt (x := y)
          (by rw [(h y).symm_apply_eq.mpr (hx y).symm]
              exact (hb.isOpen (mem_range_self k)).mem_nhds hk))
      exact ⟨(j, k), fun _ ↦ ⟨hj, hj', hk'⟩⟩
    exact ⟨(0, 0), fun h ↦ (hy h).elim⟩
  choose c hc using pick
  obtain ⟨p, hp⟩ := matching B hb c
  let T (n : ℕ) := {y | ∀ i ≤ n, c i y = c i p ∧ (p ∈ B i → y ∈ B i)}
  refine ⟨p, T, fun i ↦ B (c i p).1, ?_, ?_, ?_⟩
  · intro n U hU
    have H : ∀ᶠ y in 𝓝 p, ∀ i ∈ Iic n, p ∈ B i → y ∈ B i := by
      apply (eventually_all_finite (finite_Iic n)).mpr
      intro i _
      by_cases hpi : p ∈ B i
      · filter_upwards [(hb.isOpen (mem_range_self i)).mem_nhds hpi] with _ hy _
        exact hy
      exact Eventually.of_forall fun _ hh ↦ (hpi hh).elim
    refine Set.Infinite.mono ?_ (hp n (U ∩ {y | ∀ i ∈ Iic n, p ∈ B i → y ∈ B i}) (inter_mem hU H))
    exact fun _ hy ↦ ⟨hy.1.1, fun i hi ↦ ⟨hy.2 i hi, hy.1.2 i hi⟩⟩
  · intro i hi
    exact (hb.isOpen (mem_range_self _)).mem_nhds (hc i p hi).1
  intro n i hi hpi y hy z hz w hw
  have hy' := hc i y ((hy i hi).2 hpi)
  have hz' := hc i z ((hz i hi).2 hpi)
  rw [(hy i hi).1] at hy'
  rw [(hz i hi).1] at hz'
  exact hz'.2.2 (hy'.2.1 hw)

section Permute

variable {ι : Type*} (f : ι → X ≃ₜ X) (A : Set X)

private def act (σ : Equiv.Perm ι) (y : X) : X :=
  open Classical in
  if h : ∃ i, (f i).symm y ∈ A then f (σ h.choose) ((f h.choose).symm y) else y

variable {f A}

private theorem act_apply (hd : Pairwise (Disjoint on fun i ↦ (f i).symm ⁻¹' A))
    (σ : Equiv.Perm ι) (i : ι) {y : X} (hy : (f i).symm y ∈ A) :
    act f A σ y = f (σ i) ((f i).symm y) := by
  have he : ∃ j, (f j).symm y ∈ A := ⟨i, hy⟩
  have eq : he.choose = i := by
    by_contra h
    exact disjoint_left.mp (hd h) (show y ∈ (f he.choose).symm ⁻¹' A from he.choose_spec) hy
  rw [act, dite_eq_left he, eq]

private theorem act_inverse (hd : Pairwise (Disjoint on fun i ↦ (f i).symm ⁻¹' A))
    (σ : Equiv.Perm ι) : LeftInverse (act f A σ.symm) (act f A σ) := by
  intro y
  by_cases he : ∃ j, (f j).symm y ∈ A
  · obtain ⟨i, hi⟩ := he
    rw [act_apply hd σ i hi, act_apply hd σ.symm (σ i) (by simpa using hi)]
    simp
  simp [act, he]

variable [Finite ι]

private theorem act_cont {A : Set X} (ha : IsClopen A)
    (hd : Pairwise (Disjoint on fun i ↦ (f i).symm ⁻¹' A))
    (σ : Equiv.Perm ι) : Continuous (act f A σ) := by
  have ho (i : ι) := ha.preimage (f i).symm.continuous
  refine continuous_iff_continuousAt.mpr fun y ↦ ?_
  by_cases he : ∃ j, (f j).symm y ∈ A
  · obtain ⟨i, hi⟩ := he
    apply ((f (σ i)).continuous.comp (f i).symm.continuous).continuousAt.congr
    filter_upwards [(ho i).isOpen.mem_nhds (x := y) hi] with z hz
    exact (act_apply hd σ i hz).symm
  apply continuous_id.continuousAt.congr
  filter_upwards [(isClopen_iUnion_of_finite ho).compl.isOpen.mem_nhds (x := y)
    (fun h ↦ he (mem_iUnion.mp h))] with z hz
  have hn : ¬ ∃ i, (f i).symm z ∈ A := fun h ↦ hz (mem_iUnion.mpr h)
  simp [act, hn]

private def permute (ha : IsClopen A)
    (hd : Pairwise (Disjoint on fun i ↦ (f i).symm ⁻¹' A))
    (σ : Equiv.Perm ι) : X ≃ₜ X where
  toFun := act f A σ
  invFun := act f A σ.symm
  left_inv := act_inverse hd σ
  right_inv := act_inverse hd σ.symm
  continuous_toFun := act_cont ha hd σ
  continuous_invFun := act_cont ha hd σ.symm

end Permute

private theorem separate [TotallySeparatedSpace X] {ι : Type} [Finite ι]
    (f : ι → X ≃ₜ X) (x : X) (hinj : Injective fun i ↦ f i x) (U : Set X)
    (hu : IsClopen U) (hx : ∀ i, f i x ∈ U) :
    ∃ A, IsClopen A ∧ x ∈ A ∧ Pairwise (Disjoint on fun i ↦ (f i).symm ⁻¹' A) ∧
      ∀ i, (f i).symm ⁻¹' A ⊆ U := by
  have cut (i j : ι) : ∃ C, IsClopen C ∧ x ∈ C ∧
      (i ≠ j → ∀ y ∈ C, ∀ z ∈ C, f i y ≠ f j z) := by
    by_cases h : i = j
    · exact ⟨univ, isClopen_univ, mem_univ _, fun hn ↦ (hn h).elim⟩
    obtain ⟨D, hd, hi, hj⟩ := exists_isClopen_of_totally_separated (hinj.ne h)
    refine ⟨f i ⁻¹' D ∩ f j ⁻¹' Dᶜ,
      (hd.preimage (f i).continuous).inter (hd.compl.preimage (f j).continuous),
      ⟨hi, hj⟩, fun _ y hy z hz he ↦ hz.2 ?_⟩
    exact he ▸ (show f i y ∈ D from hy.1)
  choose C hc hxC hsep using cut
  let A := (⋂ i, f i ⁻¹' U) ∩ ⋂ i, ⋂ j, C i j
  have ha : IsClopen A :=
    (isClopen_iInter_of_finite fun i ↦ hu.preimage (f i).continuous).inter
      (isClopen_iInter_of_finite fun i ↦ isClopen_iInter_of_finite (hc i))
  refine ⟨A, ha, ⟨mem_iInter.mpr hx, mem_iInter₂.mpr hxC⟩, ?_, ?_⟩
  · intro i j hij
    refine disjoint_left.mpr fun y hi hj ↦ ?_
    exact hsep i j hij _ (mem_iInter₂.mp hi.2 i j) _ (mem_iInter₂.mp hj.2 i j)
      (by simp)
  · intro i y hy
    have hm : f i ((f i).symm y) ∈ U := mem_iInter.mp hy.1 i
    rwa [Homeomorph.apply_symm_apply] at hm

private theorem cycle [TotallySeparatedSpace X] (p x : X) (n : ℕ) (U S : Set X)
    (hu : IsClopen U) (hs : (U ∩ S).Infinite)
    (h : X → X ≃ₜ X) (hx : ∀ y, h y x = y) :
    ∃ (V : Set X) (e : X ≃ₜ X), IsClopen V ∧ p ∉ V ∧ V ⊆ U ∧
      (∀ y ∉ V, e y = y) ∧ (∃ y ∈ V, 0 < n → e^[n] y ≠ y) ∧
      ∀ y ∈ V, ∃ a ∈ S, ∃ b ∈ S, ∃ w, y = h a w ∧ e y = h b w := by
  let v := (hs.sdiff (finite_singleton p)).natEmbedding _
  let a (i : Fin (n + 1)) := (v i).val
  let f (i : Fin (n + 1)) := h (a i)
  have hmem (i : Fin (n + 1)) : a i ∈ (U ∩ S) \ {p} := (v i).property
  have hfx (i : Fin (n + 1)) : f i x = a i := hx _
  have hinj : Injective fun i ↦ f i x := by
    intro i j hij
    change f i x = f j x at hij
    rw [hfx i, hfx j] at hij
    exact Fin.ext (v.injective (Subtype.ext hij))
  have avoid (i : Fin (n + 1)) : ∃ C, IsClopen C ∧ a i ∈ C ∧ p ∉ C :=
    exists_isClopen_of_totally_separated (show a i ≠ p from (hmem i).2)
  choose C hc hac hpc using avoid
  let R := U ∩ ⋃ i, C i
  have hr : IsClopen R := hu.inter (isClopen_iUnion_of_finite hc)
  obtain ⟨A, ha, hxa, hd, hsub⟩ := separate f x hinj R hr fun i ↦ by
    rw [hfx]
    exact ⟨(hmem i).1.1, mem_iUnion.mpr ⟨i, hac i⟩⟩
  let V := ⋃ i, (f i).symm ⁻¹' A
  have hv : IsClopen V := isClopen_iUnion_of_finite fun i ↦ ha.preimage (f i).symm.continuous
  have hvr : V ⊆ R := iUnion_subset hsub
  let σ := finRotate (n + 1)
  let e := permute ha hd σ
  have he (i : Fin (n + 1)) {y : X} (hy : (f i).symm y ∈ A) :
      e y = f (σ i) ((f i).symm y) := act_apply hd σ i hy
  refine ⟨V, e, hv, ?_, hvr.trans inter_subset_left, ?_, ?_, ?_⟩
  · intro hp
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hvr hp).2
    exact hpc i hi
  · intro y hy
    have hn : ¬ ∃ i, (f i).symm y ∈ A := fun h ↦ hy (mem_iUnion.mpr h)
    change act f A σ y = y
    simp [act, hn]
  · refine ⟨f 0 x, mem_iUnion.mpr ⟨0, by simpa using hxa⟩, fun hn ↦ ?_⟩
    have step (k : ℕ) (hk : k ≤ n) : e^[k] (f 0 x) = f ⟨k, by omega⟩ x := by
      induction k with
      | zero => rfl
      | succ k ih =>
        rw [iterate_succ_apply', ih (by omega), he ⟨k, by omega⟩ (by simpa using hxa),
          Homeomorph.symm_apply_apply, show σ ⟨k, by omega⟩ = ⟨k+1, by omega⟩ from
            finRotate_of_lt hk]
    rw [step n le_rfl]
    exact hinj.ne (by intro h; have := congrArg Fin.val h; simp at this; omega)
  · intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    exact ⟨a i, (hmem i).1.2, a (σ i), (hmem (σ i)).1.2, (f i).symm y,
      ((f i).apply_symm_apply y).symm, he i hi⟩

section Glue

variable {V : ℕ → Set X} {e : ℕ → X ≃ₜ X}

private def glue (V : ℕ → Set X) (e : ℕ → X ≃ₜ X) (x : X) : X :=
  open Classical in
  if h : ∃ n, x ∈ V n then e h.choose x else x

private theorem glue_apply (hd : Pairwise (Disjoint on V)) (e : ℕ → X ≃ₜ X)
    {n : ℕ} {x : X} (hx : x ∈ V n) : glue V e x = e n x := by
  have h : ∃ n, x ∈ V n := ⟨n, hx⟩
  have eq : h.choose = n := by
    by_contra hn
    exact disjoint_left.mp (hd hn) h.choose_spec hx
  rw [glue, dite_eq_left h, eq]

private theorem preserves (hs : ∀ n x, x ∉ V n → e n x = x)
    (n : ℕ) : MapsTo (e n) (V n) (V n) := by
  intro x hx
  by_contra hn
  exact hn (((e n).injective (hs n _ hn)).symm ▸ hx)

private theorem glue_inverse (hd : Pairwise (Disjoint on V))
    (hs : ∀ n x, x ∉ V n → e n x = x) :
    LeftInverse (glue V fun n ↦ (e n).symm) (glue V e) := by
  intro x
  by_cases h : ∃ n, x ∈ V n
  · obtain ⟨n, hx⟩ := h
    rw [glue_apply hd e hx, glue_apply hd _ (preserves hs n hx)]
    exact (e n).symm_apply_apply x
  simp [glue, h]

private theorem glue_cont (hd : Pairwise (Disjoint on V)) (hv : ∀ n, IsClopen (V n))
    (hc : ∀ q : X, ∀ U ∈ 𝓝 q, ∃ D ∈ 𝓝 q, ∀ᶠ n in atTop, MapsTo (e n) D U) :
    Continuous (glue V e) := by
  refine continuous_iff_continuousAt.mpr fun q ↦ ?_
  by_cases h : ∃ n, q ∈ V n
  · obtain ⟨n, hq⟩ := h
    apply (e n).continuous.continuousAt.congr
    filter_upwards [(hv n).isOpen.mem_nhds hq] with y hy
    exact (glue_apply hd e hy).symm
  rw [ContinuousAt, show glue V e q = q by simp [glue, h]]
  refine tendsto_def.mpr fun U hu ↦ ?_
  obtain ⟨D, hD, htail⟩ := hc q U hu
  obtain ⟨N, hN⟩ := eventually_atTop.mp htail
  have head : ∀ᶠ y in 𝓝 q, ∀ n ∈ Iio N, y ∉ V n :=
    (eventually_all_finite (finite_Iio N)).mpr fun n _ ↦
      (hv n).compl.isOpen.mem_nhds (fun hx ↦ h ⟨n, hx⟩)
  filter_upwards [head, hD, hu] with y hy hyd hyu
  change glue V e y ∈ U
  by_cases he : ∃ n, y ∈ V n
  · obtain ⟨n, hn⟩ := he
    rw [glue_apply hd e hn]
    exact hN n (le_of_not_gt fun hlt ↦ hy n hlt hn) hyd
  simpa [glue, he] using hyu

private theorem contradiction [TorsionHomeomorphismGroup X]
    (hd : Pairwise (Disjoint on V)) (hv : ∀ n, IsClopen (V n))
    (hs : ∀ n x, x ∉ V n → e n x = x)
    (hl : ∀ n, ∃ y ∈ V n, 0 < n → (e n)^[n] y ≠ y)
    (hc : ∀ q : X, ∀ U ∈ 𝓝 q, ∃ D ∈ 𝓝 q, ∀ᶠ n in atTop,
      MapsTo (e n) D U ∧ MapsTo (e n).symm D U) : False := by
  have hs' : ∀ n x, x ∉ V n → (e n).symm x = x :=
    fun n x hx ↦ (e n).symm_apply_eq.mpr (hs n x hx).symm
  choose D hD hmap using hc
  let F : X ≃ₜ X :=
    { toFun := glue V e
      invFun := glue V fun n ↦ (e n).symm
      left_inv := glue_inverse hd hs
      right_inv := glue_inverse hd (e := fun n ↦ (e n).symm) hs'
      continuous_toFun := glue_cont hd hv fun q U h ↦
        ⟨D q U h, hD q U h, (hmap q U h).mono fun _ hn ↦ hn.1⟩
      continuous_invFun := glue_cont hd hv fun q U h ↦
        ⟨D q U h, hD q U h, (hmap q U h).mono fun _ hn ↦ hn.2⟩ }
  obtain ⟨n, hn, he⟩ := TorsionHomeomorphismGroup.out F
  obtain ⟨y, hy, hy'⟩ := hl n
  have same (i : ℕ) : F^[i] y = (e n)^[i] y := by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [iterate_succ_apply', ih, iterate_succ_apply']
      exact glue_apply hd e ((preserves hs n).iterate i hy)
  exact hy' hn ((same n).symm.trans (congrFun he y))

end Glue

/-- Second countability and total separation force a homogeneous space with
a torsion homeomorphism group to be countable. -/
theorem countable_of_torsion [SecondCountableTopology X] [HomogeneousSpace X]
    [TotallySeparatedSpace X] [TorsionHomeomorphismGroup X] : Countable X := by
  classical
  by_contra hn
  have : Uncountable X := ⟨hn⟩
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨b, hc, _, hb⟩ := exists_countable_basis X
  obtain ⟨U, hu, _⟩ := hb.mem_nhds_iff.mp (univ_mem (f := 𝓝 x))
  obtain ⟨B, rfl⟩ := hc.exists_eq_range ⟨U, hu⟩
  choose h hx using HomogeneousSpace.out x
  obtain ⟨p, S, D, hs, hD, ctrl⟩ := controls B hb x h hx
  -- Countably many clopen cuts suffice to separate p from all other points.
  let C := {U : Set X // IsClopen U ∧ p ∈ U}
  have pick (i : ℕ) : ∃ W : C, (∃ V : C, Disjoint (B i) V.val) → Disjoint (B i) W.val := by
    by_cases h : ∃ V : C, Disjoint (B i) V.val
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    exact ⟨⟨univ, isClopen_univ, mem_univ _⟩, fun he ↦ (h he).elim⟩
  choose W hW using pick
  have avoid (q : X) (hq : q ≠ p) : ∃ i, q ∉ (W i).val := by
    obtain ⟨A, ha, hqA, hpA⟩ := exists_isClopen_of_totally_separated hq
    obtain ⟨_, ⟨i, rfl⟩, hi, hiA⟩ := hb.mem_nhds_iff.mp (ha.isOpen.mem_nhds hqA)
    have hd := hW i ⟨⟨Aᶜ, ha.compl, hpA⟩, disjoint_left.mpr fun _ hy hz ↦ hz (hiA hy)⟩
    exact ⟨i, fun hm ↦ disjoint_left.mp hd hi hm⟩
  -- At step n cut out the support of the new cycle and enforce the nth clopen cut.
  choose V e hv hpv hsub hfix hlong hact using fun n (R : C) ↦
    cycle p x n R.val (S n) R.property.1
      (hs n R.val (R.property.1.isOpen.mem_nhds R.property.2)) h hx
  let step (n : ℕ) (R : C) : C :=
    ⟨R.val ∩ (W n).val ∩ (V n R)ᶜ,
      (R.property.1.inter (W n).property.1).inter (hv n R).compl,
      ⟨R.property.2, (W n).property.2⟩, hpv n R⟩
  let R : ℕ → C := Nat.rec ⟨univ, isClopen_univ, mem_univ _⟩ step
  have ha : Antitone fun n ↦ (R n).val := antitone_nat_of_succ_le fun _ _ hy ↦ hy.1.1
  have sep {i j : ℕ} (hij : i < j) : Disjoint (V i (R i)) (V j (R j)) := by
    refine disjoint_left.mpr fun y hi hj ↦ ?_
    have hy : y ∈ (R (i + 1)).val := ha hij (hsub j (R j) hj)
    exact hy.2 hi
  have hd : Pairwise (Disjoint on fun n ↦ V n (R n)) :=
    fun _ _ hij ↦ (lt_or_gt_of_ne hij).elim sep (fun h ↦ (sep h).symm)
  refine contradiction hd (fun n ↦ hv n (R n))
    (e := fun n ↦ e n (R n)) (fun n ↦ hfix n (R n)) (fun n ↦ hlong n (R n)) ?_
  intro q U hu
  by_cases hq : q = p
  · subst q
    obtain ⟨_, ⟨i, rfl⟩, hi, hiU⟩ := hb.mem_nhds_iff.mp hu
    refine ⟨D i ∩ U, inter_mem (hD i hi) hu, ?_⟩
    filter_upwards [eventually_ge_atTop i] with n hn
    have both (y : X) : (y ∈ D i ∩ U → e n (R n) y ∈ U) ∧
        (e n (R n) y ∈ D i ∩ U → y ∈ U) := by
      by_cases hy : y ∈ V n (R n)
      · obtain ⟨a, ha, b, hb, w, rfl, he⟩ := hact n (R n) y hy
        rw [he]
        exact ⟨fun h' ↦ hiU (by simpa using ctrl n i hn hi a ha b hb _ h'.1),
          fun h' ↦ hiU (by simpa using ctrl n i hn hi b hb a ha _ h'.1)⟩
      rw [hfix n (R n) y hy]
      exact ⟨And.right, And.right⟩
    exact ⟨fun {y} hy ↦ (both y).1 hy, fun {y} hy ↦
      (both ((e n (R n)).symm y)).2 (by simpa using hy)⟩
  obtain ⟨i, hi⟩ := avoid q hq
  refine ⟨U ∩ (W i).valᶜ, inter_mem hu ((W i).property.1.compl.isOpen.mem_nhds hi), ?_⟩
  filter_upwards [eventually_ge_atTop (i + 1)] with n hn
  have fix (y : X) (hy : y ∈ U ∩ (W i).valᶜ) : e n (R n) y = y := by
    apply hfix
    intro he
    have hm : y ∈ (R (i + 1)).val := ha hn (hsub n (R n) he)
    exact hy.2 hm.1.2
  exact ⟨fun {y} hy ↦ (fix y hy).symm ▸ hy.1, fun {y} hy ↦
    ((e n (R n)).symm_apply_eq.mpr (fix y hy).symm).symm ▸ hy.1⟩

end LongCycles

variable {X : Type*} [TopologicalSpace X]

/-- A separable metrizable homogeneous totally separated space with torsion
homeomorphism group is countable, hence strongly locally homogeneous. -/
theorem slh_of_separable_metrizable_totallySeparated_torsion [MetrizableSpace X]
    [SeparableSpace X] [TotallySeparatedSpace X] [HomogeneousSpace X]
    [TorsionHomeomorphismGroup X] : StronglyLocallyHomogeneousSpace X := by
  let := metrizableSpaceMetric X
  have : Countable X := LongCycles.countable_of_torsion
  exact
    OpenProblems.Solutions.ClopenTranslationSwap.stronglyLocallyHomogeneousSpace_of_zeroDimensional
      HomogeneousSpace.out

/-- A disconnected separable metrizable strongly 2-homogeneous space with torsion homeomorphism
group is strongly locally homogeneous. -/
theorem slh_of_stronglyTwoHomogeneous_separable_metrizable_torsion_not_connected
    [MetrizableSpace X] [SeparableSpace X] [StronglyTwoHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] (hd : ¬ PreconnectedSpace X) :
    StronglyLocallyHomogeneousSpace X := by
  have : TotallySeparatedSpace X := stronglyTwoHomogeneous_not_connected_totallySeparated hd
  have : BihomogeneousSpace X := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace X := PolishSpaces.bihomogeneous_homogeneous
  exact slh_of_separable_metrizable_totallySeparated_torsion

end TopologyByExample.HomeoGroups
