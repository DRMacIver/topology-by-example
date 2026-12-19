/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Topology.Bases
import Mathlib.Topology.MetricSpace.Basic

/-!
# Countably many motions for strong local homogeneity

In a second countable metric space with strong local homogeneity one can choose
a countable family of homeomorphisms so that every subspace invariant under
them is itself strongly locally homogeneous. Two successive local corrections
shrink the active regions for both a homeomorphism and its inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function TopologicalSpace Topology Metric

namespace TopologyByExample.HomeoGroups.DenseMotions

variable {X : Type*} [MetricSpace X]

omit [MetricSpace X] in
private theorem agree {U : ℕ → Set X} (hm : ∀ n, U (n + 1) ⊆ U n)
    (f : ℕ → X → X) (hs : ∀ n, EqOn (f (n + 1)) (f n) (U n)ᶜ) {n m : ℕ} (h : n ≤ m) :
    EqOn (f m) (f n) (U n)ᶜ := by
  have ha : Antitone U := antitone_nat_of_succ_le hm
  induction m, h using Nat.le_induction with
  | base => exact fun _ _ ↦ rfl
  | succ m h ih => exact ((hs m).mono (compl_subset_compl.mpr (ha h))).trans ih

private theorem limit (x y : X) (f : ℕ → X ≃ₜ X) (U V : ℕ → Set X)
    (hu : ∀ n, U n ∈ 𝓝 x) (hv : ∀ n, V n ∈ 𝓝 y)
    (hux : ∀ W ∈ 𝓝 x, ∃ n, U n ⊆ W) (hvy : ∀ W ∈ 𝓝 y, ∃ n, V n ⊆ W)
    (hf : ∀ n m, n ≤ m → EqOn (f m) (f n) (U n)ᶜ)
    (hg : ∀ n m, n ≤ m → EqOn (f m).symm (f n).symm (V n)ᶜ)
    (he : ∀ n z, z ∈ U n ↔ f n z ∈ V n) :
    ∃ u : X → X, Continuous u ∧ u x = y ∧ ∀ n, EqOn u (f n) (U n)ᶜ := by
  classical
  have away (z : X) (hz : z ≠ x) : ∃ n, (U n)ᶜ ∈ 𝓝 z := by
    obtain ⟨A, B, ho, hp, hx, hzl, hd⟩ := t2_separation hz.symm
    obtain ⟨n, hn⟩ := hux A (ho.mem_nhds hx)
    exact ⟨n, mem_of_superset (hp.mem_nhds hzl) fun _ hb ha ↦ disjoint_left.mp hd (hn ha) hb⟩
  let u (z : X) := if h : z ≠ x then f (away z h).choose z else y
  have hxy : u x = y := by simp [u]
  have hu' (n : ℕ) : EqOn u (f n) (U n)ᶜ := by
    intro z hz
    have hzx : z ≠ x := fun h ↦ hz (h.symm ▸ mem_of_mem_nhds (hu n))
    rw [show u z = _ from dite_eq_left hzx]
    let m := (away z hzx).choose
    have hm : z ∈ (U m)ᶜ := mem_of_mem_nhds (away z hzx).choose_spec
    exact (hf m (max m n) (le_max_left ..) hm).symm.trans (hf n _ (le_max_right ..) hz)
  refine ⟨u, continuous_iff_continuousAt.mpr fun z ↦ ?_, hxy, hu'⟩
  by_cases hz : z = x
  · subst z
    apply tendsto_def.mpr
    intro W hw
    rw [hxy] at hw
    obtain ⟨n, hn⟩ := hvy W hw
    refine mem_of_superset (hu n) fun z hz ↦ hn ?_
    by_cases hzx : z = x
    · rw [hzx, hxy]
      exact mem_of_mem_nhds (hv n)
    by_contra hnot
    obtain ⟨m, hm⟩ := away z hzx
    have hm' : z ∈ (U m)ᶜ := mem_of_mem_nhds hm
    have hval : f (max m n) z = u z :=
      (hf m _ (le_max_left ..) hm').trans (hu' m hm').symm
    have hrev : (f n).symm (u z) = z := (hg n _ (le_max_right m n) hnot).symm.trans
      ((congrArg (f (max m n)).symm hval.symm).trans ((f _).symm_apply_apply z))
    exact hnot (((f n).symm_apply_eq.mp hrev).symm ▸ (he n z).mp hz)
  · obtain ⟨n, hn⟩ := away z hz
    apply (f n).continuous.continuousAt.congr
    exact Filter.eventuallyEq_iff_exists_mem.mpr ⟨_, hn, (hu' n).symm⟩

private def Supported (V : Set X) (g : X ≃ₜ X) := ∀ z, z ∉ V → g z = z

private def Good (S V : Set X) :=
  ∀ x ∈ V, ∀ U : Set X, IsOpen U → (V ∩ U).Nonempty →
    ∃ g : X ≃ₜ X, Supported V g ∧ g x ∈ U ∧ ∀ z, z ∈ S ↔ g z ∈ S

private structure Stage (S : Set X) (B : Set (Set X)) (x y : X) where
  e : X ≃ₜ X
  V : Set X
  base : V ∈ B
  hx : e x ∈ V
  hy : y ∈ V
  inv : ∀ z, z ∈ S ↔ e z ∈ S

variable {S : Set X} {B : Set (Set X)} {x y : X}

private theorem step (hb : IsTopologicalBasis B) (hg : ∀ V ∈ B, Good S V)
    (s : Stage S B x y) (U W : Set X) (hu : IsOpen U) (hw : IsOpen W)
    (hx : x ∈ U) (hy : y ∈ W) :
    ∃ t : Stage S B x y, t.V ⊆ s.V ∩ W ∧
      t.e ⁻¹' t.V ⊆ s.e ⁻¹' s.V ∩ U ∧ EqOn t.e s.e (s.e ⁻¹' s.V)ᶜ ∧
      EqOn t.e.symm s.e.symm s.Vᶜ := by
  obtain ⟨A, ha, hxa, has⟩ := hb.exists_subset_of_mem_open
    (show x ∈ s.e ⁻¹' s.V ∩ U from ⟨s.hx, hx⟩)
    (((hb.isOpen s.base).preimage s.e.continuous).inter hu)
  obtain ⟨g, hfix, hgy, hinv⟩ := hg _ s.base y s.hy (s.e '' A)
    (s.e.isOpenMap _ (hb.isOpen ha)) ⟨_, s.hx, mem_image_of_mem _ hxa⟩
  let u := s.e.trans g.symm
  have hya : y ∈ u '' A := by
    obtain ⟨a, h, he⟩ := hgy
    exact ⟨a, h, g.symm_apply_eq.mpr he⟩
  obtain ⟨D, hd, hyd, hds⟩ := hb.exists_subset_of_mem_open
    (show y ∈ s.V ∩ W ∩ u '' A from ⟨⟨s.hy, hy⟩, hya⟩)
    (((hb.isOpen s.base).inter hw).inter (u.isOpenMap _ (hb.isOpen ha)))
  obtain ⟨a, h₁, h₂⟩ := hya
  obtain ⟨k, hkfix, hkx, hkinv⟩ := hg A ha x hxa (u ⁻¹' D)
    ((hb.isOpen hd).preimage u.continuous) ⟨a, h₁, show u a ∈ D from h₂.symm ▸ hyd⟩
  let t : Stage S B x y :=
    ⟨k.trans u, D, hd, hkx, hyd, fun z ↦ (hkinv z).trans ((s.inv _).trans
      (by simpa [u] using (hinv (g.symm (s.e (k z)))).symm))⟩
  have he : EqOn t.e s.e (s.e ⁻¹' s.V)ᶜ := by
    intro z hz
    change g.symm (s.e (k z)) = s.e z
    rw [hkfix _ (fun h ↦ hz (has h).1)]
    exact g.symm_apply_eq.mpr (hfix _ hz).symm
  refine ⟨t, fun _ h ↦ (hds h).1, ?_, he, ?_⟩
  · intro z hz
    obtain ⟨b, hba, heq⟩ := (hds hz).2
    have hm : k z ∈ A := u.injective heq ▸ hba
    exact has (by by_contra h; rw [hkfix z h] at hm; exact h hm)
  · intro z hz
    apply t.e.symm_apply_eq.mpr
    exact (s.e.apply_symm_apply z).symm.trans
      (he (show s.e.symm z ∈ (s.e ⁻¹' s.V)ᶜ by simpa using hz)).symm


private theorem move (hb : IsTopologicalBasis B) (hg : ∀ V ∈ B, Good S V)
    {Z : Set X} (hz : Z ∈ B) (hx : x ∈ Z) (hy : y ∈ Z) (hxs : x ∈ S) (hys : y ∈ S) :
    ∃ e : X ≃ₜ X, e x = y ∧ Supported Z e ∧ ∀ z, z ∈ S ↔ e z ∈ S := by
  let r (n : ℕ) := (1 : ℝ) / (n + 1)
  have hr (n) : 0 < r n := by unfold r; positivity
  choose next hV hU hf hg' using fun n s ↦ step hb hg s (ball x (r n)) (ball y (r n))
    isOpen_ball isOpen_ball (mem_ball_self (hr n)) (mem_ball_self (hr n))
  let a : Stage S B x y := ⟨Homeomorph.refl X, Z, hz, hx, hy, fun _ ↦ Iff.rfl⟩
  let s : ℕ → Stage S B x y := fun n ↦ Nat.rec a next n
  let f (n : ℕ) := (s n).e
  let V (n : ℕ) := (s n).V
  let U (n : ℕ) := f n ⁻¹' V n
  have h₁ (n : ℕ) : U n ∈ 𝓝 x :=
    ((hb.isOpen (s n).base).preimage (f n).continuous).mem_nhds (s n).hx
  have h₂ (n : ℕ) : V n ∈ 𝓝 y := (hb.isOpen (s n).base).mem_nhds (s n).hy
  have h₃ (W : Set X) (hw : W ∈ 𝓝 x) : ∃ n, U n ⊆ W := by
    obtain ⟨n, -, hn⟩ := nhds_basis_ball_inv_nat_succ.mem_iff.mp hw
    exact ⟨n + 1, fun z hm ↦ hn (hU n (s n) hm).2⟩
  have h₄ (W : Set X) (hw : W ∈ 𝓝 y) : ∃ n, V n ⊆ W := by
    obtain ⟨n, -, hn⟩ := nhds_basis_ball_inv_nat_succ.mem_iff.mp hw
    exact ⟨n + 1, fun z hm ↦ hn (hV n (s n) hm).2⟩
  have h₅ (n m : ℕ) (h : n ≤ m) : EqOn (f m) (f n) (U n)ᶜ :=
    agree (U := U) (fun i _ ht ↦ (hU i (s i) ht).1) (fun i ↦ f i)
      (fun i ↦ hf i (s i)) h
  have h₆ (n m : ℕ) (h : n ≤ m) : EqOn (f m).symm (f n).symm (V n)ᶜ :=
    agree (U := V) (fun i _ ht ↦ (hV i (s i) ht).1) (fun i ↦ (f i).symm)
      (fun i ↦ hg' i (s i)) h
  obtain ⟨u, hu, hux, hu'⟩ := limit x y f U V h₁ h₂ h₃ h₄ h₅ h₆ (fun _ _ ↦ Iff.rfl)
  have hm (n : ℕ) (z : X) : z ∈ V n ↔ (f n).symm z ∈ U n := by simp [U]
  obtain ⟨v, hv, hvy, hv'⟩ := limit y x (fun i ↦ (f i).symm) V U h₂ h₁ h₄ h₃ h₆ h₅ hm
  have hleft : LeftInverse v u := by
    intro z
    by_cases h : z = x
    · rw [h, hux, hvy]
    obtain ⟨n, hn⟩ := h₃ _ (isOpen_compl_singleton.mem_nhds (Ne.symm h))
    have hzn : z ∉ U n := fun hz ↦ hn hz rfl
    rw [hu' n hzn, hv' n (show f n z ∉ V n from hzn), Homeomorph.symm_apply_apply]
  have hright : RightInverse v u := by
    intro z
    by_cases h : z = y
    · rw [h, hvy, hux]
    obtain ⟨n, hn⟩ := h₄ _ (isOpen_compl_singleton.mem_nhds (Ne.symm h))
    have hzn : z ∉ V n := fun hz ↦ hn hz rfl
    rw [hv' n hzn, hu' n (show (f n).symm z ∉ U n from mt (hm n z).mpr hzn),
      Homeomorph.apply_symm_apply]
  refine ⟨⟨⟨u, v, hleft, hright⟩, hu, hv⟩, hux, fun z h ↦ hu' 0 h, fun z ↦ ?_⟩
  change z ∈ S ↔ u z ∈ S
  by_cases h : z = x
  · rw [h, hux]
    exact iff_of_true hxs hys
  obtain ⟨n, hn⟩ := h₃ _ (isOpen_compl_singleton.mem_nhds (Ne.symm h))
  rw [hu' n (show z ∉ U n from fun hz ↦ hn hz rfl)]
  exact (s n).inv _

private theorem inherits (hb : IsTopologicalBasis B) (hg : ∀ V ∈ B, Good S V) :
    StronglyLocallyHomogeneousSpace S := by
  refine ⟨fun x W hw hx ↦ ?_⟩
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hw
  obtain ⟨V, hv, hxv, hsub⟩ := hb.exists_subset_of_mem_open (show x.val ∈ U from hx) hu
  refine ⟨Subtype.val ⁻¹' V, (hb.isOpen hv).preimage continuous_subtypeVal, hxv,
    preimage_mono hsub, fun a ha b hb' ↦ ?_⟩
  obtain ⟨g, he, hfix, hi⟩ := move hb hg hv ha hb' a.property b.property
  exact ⟨g.sets (Set.ext hi), Subtype.ext he, fun z hz ↦ Subtype.ext (hfix _ hz)⟩

/-- In a second countable strongly locally homogeneous metric space, a countable
family of homeomorphisms suffices to give strong local homogeneity to every
subspace invariant under the family. -/
theorem exists_family (X : Type*) [MetricSpace X] [SecondCountableTopology X]
    [StronglyLocallyHomogeneousSpace X] :
    ∃ F : Set (X ≃ₜ X), F.Countable ∧
      ∀ S : Set X, (∀ g ∈ F, ∀ z, z ∈ S ↔ g z ∈ S) → StronglyLocallyHomogeneousSpace S := by
  let A := {V : Set X | IsOpen V ∧ ∀ x ∈ V, ∀ y ∈ V, ∃ g : X ≃ₜ X, g x = y ∧ Supported V g}
  have ha : IsTopologicalBasis A := by
    apply isTopologicalBasis_of_isOpen_of_nhds (s := A) (fun _ h ↦ h.1)
    intro x U hx hu
    obtain ⟨V, hv, h, hsub, hm⟩ := StronglyLocallyHomogeneousSpace.out x U hu hx
    exact ⟨V, ⟨hv, hm⟩, h, hsub⟩
  obtain ⟨B, hba, hc, hb⟩ := ha.exists_countable
  have selection (V W : B) := isOpen_biUnion_countable
    {g : X ≃ₜ X | Supported V g} (fun g ↦ g ⁻¹' (W : Set X))
    (fun g _ ↦ (hb.isOpen W.property).preimage g.continuous)
  choose D hD hDc hcov using selection
  have := hc.to_subtype
  refine ⟨⋃ V, ⋃ W, D V W, countable_iUnion fun V ↦ countable_iUnion (hDc V),
    fun S hi ↦ inherits hb ?_⟩
  intro V hv x hx U hu hne
  obtain ⟨y, hyv, hyu⟩ := hne
  obtain ⟨W, hw, hyw, hwu⟩ := hb.exists_subset_of_mem_open hyu hu
  obtain ⟨g, hg, hs⟩ := (hba hv).2 x hx y hyv
  have hmem : x ∈ ⋃ f ∈ D ⟨V, hv⟩ ⟨W, hw⟩, f ⁻¹' W := by
    rw [hcov]
    exact mem_iUnion₂.mpr ⟨g, hs, show g x ∈ W from hg.symm ▸ hyw⟩
  obtain ⟨f, hf, he⟩ := mem_iUnion₂.mp hmem
  exact ⟨f, hD _ _ hf, hwu he, hi f (mem_iUnion₂.mpr ⟨_, _, hf⟩)⟩

end TopologyByExample.HomeoGroups.DenseMotions
