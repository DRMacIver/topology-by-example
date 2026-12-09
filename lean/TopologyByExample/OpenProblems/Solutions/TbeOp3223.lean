/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-!
# TBE-OP-3223: a locally strongly paracompact group that is not strongly paracompact

Answer to Arhangel'skii–Tkachenko Open Problem 3.2.1 (negative, following Antonyan's Remark 1.8):
the abelian group `ℝ × D^ℕ`, with `D` an uncountable discrete group, is locally strongly
paracompact but not strongly paracompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology PiNat
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1 (IsStronglyParacompact)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3223

/-- A discrete copy of the additive group `ℝ` (only its uncountability matters). -/
def D : Type := ℝ

instance : AddCommGroup D := inferInstanceAs (AddCommGroup ℝ)
instance : TopologicalSpace D := ⊥
instance : DiscreteTopology D := ⟨rfl⟩
instance : Uncountable D := inferInstanceAs (Uncountable ℝ)

/-- The Baire-type space `D^ℕ`. -/
abbrev B : Type := ℕ → D

/-- Transfer of strong paracompactness along a homeomorphism. -/
theorem sp_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y)
    (h : IsStronglyParacompact Y) : IsStronglyParacompact X := by
  intro 𝒰 hUo hUc
  obtain ⟨𝒱, hV, hVc, hsf⟩ := h ((fun U => e.symm ⁻¹' U) '' 𝒰)
    (by rintro _ ⟨U, hU, rfl⟩; exact (hUo U hU).preimage e.symm.continuous)
    (by
      rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hUc, preimage_univ])
  refine ⟨(fun V => e ⁻¹' V) '' 𝒱, ?_, ?_, ?_⟩
  · rintro _ ⟨V, hV', rfl⟩
    obtain ⟨hVo, _, ⟨U, hU, rfl⟩, hVU⟩ := hV V hV'
    refine ⟨hVo.preimage e.continuous, U, hU, fun x hx => ?_⟩
    have := hVU hx
    simpa using this
  · rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hVc, preimage_univ]
  · rintro _ ⟨V, hV', rfl⟩
    refine ((hsf V hV').image (fun V => e ⁻¹' V)).subset ?_
    rintro _ ⟨⟨W, hW, rfl⟩, ⟨x, hx1, hx2⟩⟩
    exact ⟨W, ⟨hW, e x, hx1, hx2⟩, rfl⟩

/-- The key criterion: a space mapping continuously to `D^ℕ` such that every open cover is
finitely refined over some cylinder around each point is strongly paracompact. -/
theorem sp_of_cylinder {Y : Type} [TopologicalSpace Y] (f : Y → B) (hf : Continuous f)
    (H : ∀ 𝒰 : Set (Set Y), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ → ∀ x : B, ∃ n : ℕ,
      ∃ F : Finset (Set Y), (↑F ⊆ 𝒰) ∧ f ⁻¹' cylinder x n ⊆ ⋃₀ ↑F) :
    IsStronglyParacompact Y := by
  intro 𝒰 hUo hUc
  classical
  let good : B → ℕ → Prop := fun x n =>
    ∃ F : Finset (Set Y), (↑F ⊆ 𝒰) ∧ f ⁻¹' cylinder x n ⊆ ⋃₀ ↑F
  have hgood : ∀ x, ∃ n, good x n := H 𝒰 hUo hUc
  let m : B → ℕ := fun x => Nat.find (hgood x)
  let M : B → Set B := fun x => cylinder x (m x)
  have key : ∀ x y, y ∈ M x → M y = M x := by
    intro x y hy
    have h1 : cylinder y (m x) = cylinder x (m x) := mem_cylinder_iff_eq.1 hy
    have gy : good y (m x) := by
      change ∃ F : Finset (Set Y), (↑F ⊆ 𝒰) ∧ f ⁻¹' cylinder y (m x) ⊆ ⋃₀ ↑F
      rw [h1]; exact Nat.find_spec (hgood x)
    have le1 : m y ≤ m x := Nat.find_min' (hgood y) gy
    have hx : x ∈ cylinder y (m y) :=
      cylinder_anti y le1 (by rw [h1]; exact self_mem_cylinder x _)
    have h2 : cylinder x (m y) = cylinder y (m y) := mem_cylinder_iff_eq.1 hx
    have gx : good x (m y) := by
      change ∃ F : Finset (Set Y), (↑F ⊆ 𝒰) ∧ f ⁻¹' cylinder x (m y) ⊆ ⋃₀ ↑F
      rw [h2]; exact Nat.find_spec (hgood y)
    have le2 : m x ≤ m y := Nat.find_min' (hgood x) gx
    have : m x = m y := le_antisymm le2 le1
    change cylinder y (m y) = cylinder x (m x)
    rw [← this, h1]
  have disj : ∀ x y, (M x ∩ M y).Nonempty → M x = M y := by
    rintro x y ⟨z, hzx, hzy⟩
    rw [← key x z hzx, key y z hzy]
  let rep : Set B → B := fun C => Classical.epsilon (fun z => M z = C)
  have hrep : ∀ x, M (rep (M x)) = M x := fun x =>
    Classical.epsilon_spec (p := fun z => M z = M x) ⟨x, rfl⟩
  let F : B → Finset (Set Y) := fun x => Classical.choose (Nat.find_spec (hgood x))
  have hF : ∀ x, (↑(F x) ⊆ 𝒰) ∧ f ⁻¹' M x ⊆ ⋃₀ ↑(F x) := fun x =>
    Classical.choose_spec (Nat.find_spec (hgood x))
  have hF' : ∀ x, f ⁻¹' M x ⊆ ⋃₀ ↑(F (rep (M x))) := by
    intro x
    have := (hF (rep (M x))).2
    rwa [hrep x] at this
  let 𝒱 : Set (Set Y) := {V | ∃ x, ∃ U ∈ F (rep (M x)), V = U ∩ f ⁻¹' M x}
  refine ⟨𝒱, ?_, ?_, ?_⟩
  · rintro _ ⟨x, U, hU, rfl⟩
    have hU𝒰 : U ∈ 𝒰 := (hF _).1 hU
    exact ⟨(hUo U hU𝒰).inter ((isOpen_cylinder _ _ _).preimage hf), U, hU𝒰, inter_subset_left⟩
  · apply eq_univ_of_forall
    intro p
    have hp : p ∈ f ⁻¹' M (f p) := self_mem_cylinder (f p) _
    obtain ⟨U, hU, hpU⟩ := hF' (f p) hp
    exact ⟨U ∩ f ⁻¹' M (f p), ⟨f p, U, hU, rfl⟩, hpU, hp⟩
  · rintro _ ⟨x0, U0, hU0, rfl⟩
    refine ((F (rep (M x0))).finite_toSet.image (fun U => U ∩ f ⁻¹' M x0)).subset ?_
    rintro _ ⟨⟨x, U, hU, rfl⟩, ⟨q, hq0, hq⟩⟩
    have hMM : M x = M x0 := disj x x0 ⟨f q, hq.2, hq0.2⟩
    refine ⟨U, ?_, ?_⟩
    · rw [← hMM]; exact hU
    · simp only [hMM]

/-- `K × D^ℕ` is strongly paracompact for compact `K`. -/
theorem sp_prod {K : Type} [TopologicalSpace K] [CompactSpace K] :
    IsStronglyParacompact (K × B) := by
  refine sp_of_cylinder Prod.snd continuous_snd ?_
  intro 𝒰 hUo hUc x
  classical
  have hc : IsCompact ((univ : Set K) ×ˢ ({x} : Set B)) := isCompact_univ.prod isCompact_singleton
  have hcov : (univ : Set K) ×ˢ ({x} : Set B) ⊆ ⋃ U : 𝒰, (U : Set (K × B)) := by
    rw [← sUnion_eq_iUnion, hUc]; exact subset_univ _
  obtain ⟨F, hF⟩ := hc.elim_finite_subcover (fun U : 𝒰 => (U : Set (K × B)))
    (fun U => hUo U U.property) hcov
  have hn : IsOpen (⋃ U ∈ F, (U : Set (K × B))) := isOpen_biUnion fun U _ => hUo U U.property
  obtain ⟨u, v, hu, hv, hKu, hxv, huv⟩ :=
    generalized_tube_lemma isCompact_univ isCompact_singleton hn hF
  obtain ⟨c, ⟨z, n, rfl⟩, hxc, hcv⟩ :=
    (isTopologicalBasis_cylinders (fun _ : ℕ => D)).exists_subset_of_mem_open
      (hxv (mem_singleton x)) hv
  refine ⟨n, F.image Subtype.val, ?_, ?_⟩
  · intro U hU
    simp only [Finset.coe_image, mem_image] at hU
    obtain ⟨U', -, rfl⟩ := hU
    exact U'.property
  rw [← mem_cylinder_iff_eq.1 hxc] at hcv
  rintro ⟨k, y⟩ hy
  have := huv ⟨hKu (mem_univ k), hcv hy⟩
  simp only [mem_iUnion] at this
  obtain ⟨U, hU, hkU⟩ := this
  exact ⟨U, by simp only [Finset.coe_image, mem_image]; exact ⟨U, hU, rfl⟩, hkU⟩

/-- The ambient additive group `ℝ × D^ℕ`. -/
abbrev P : Type := ℝ × B

theorem sp_closure (a b : ℝ) (hab : a < b) :
    IsStronglyParacompact ↥(closure (Ioo a b ×ˢ (univ : Set B))) := by
  have hcl : closure (Ioo a b ×ˢ (univ : Set B)) = Icc a b ×ˢ (univ : Set B) := by
    rw [closure_prod_eq, closure_Ioo hab.ne, closure_univ]
  let e : ↥(closure (Ioo a b ×ˢ (univ : Set B))) ≃ₜ (Icc a b × B) :=
    ((Homeomorph.setCongr hcl).trans (Homeomorph.Set.prod _ _)).trans
      ((Homeomorph.refl _).prodCongr (Homeomorph.Set.univ B))
  exact sp_of_homeomorph e sp_prod

/-- `ℝ × D^ℕ` is not strongly paracompact. -/
theorem not_sp : ¬ IsStronglyParacompact P := by
  intro hsp
  classical
  let A : ℤ × B → Set P := fun i =>
    Ioo ((i.1 : ℝ) - 1) ((i.1 : ℝ) + 1) ×ˢ cylinder i.2 i.1.natAbs
  have hAc : ⋃₀ range A = univ := by
    apply eq_univ_of_forall
    rintro ⟨r, y⟩
    refine ⟨A (round r, y), mem_range_self _, ?_, self_mem_cylinder _ _⟩
    have h := abs_sub_round r
    rw [abs_le] at h
    constructor <;> linarith
  obtain ⟨𝒱, hV, hVc, hsf⟩ := hsp (range A)
    (by rintro _ ⟨i, rfl⟩; exact isOpen_Ioo.prod (isOpen_cylinder _ _ _)) hAc
  have hmem : ∀ p : P, ∃ V ∈ 𝒱, p ∈ V := by
    intro p
    have h : p ∈ ⋃₀ 𝒱 := by rw [hVc]; trivial
    exact h
  -- some member containing a base point
  obtain ⟨V0, hV0, hp0⟩ := hmem ((0 : ℝ), (fun _ => (0 : D)))
  let reach : ℕ → Set (Set P) := fun k =>
    Nat.rec {V0} (fun _ S => {V | V ∈ 𝒱 ∧ ∃ V' ∈ S, (V' ∩ V).Nonempty}) k
  have reach_succ : ∀ k, reach (k + 1) = {V | V ∈ 𝒱 ∧ ∃ V' ∈ reach k, (V' ∩ V).Nonempty} :=
    fun k => rfl
  have reach_sub : ∀ k, reach k ⊆ 𝒱 := by
    intro k
    cases k with
    | zero => intro V hV; rw [show V = V0 from hV]; exact hV0
    | succ k => rw [reach_succ]; exact fun V hV => hV.1
  have reach_fin : ∀ k, (reach k).Finite := by
    intro k
    induction k with
    | zero => exact Set.finite_singleton V0
    | succ k ih =>
      rw [reach_succ]
      refine (ih.biUnion fun V' hV' => hsf V' (reach_sub k hV')).subset ?_
      rintro V ⟨hV, V', hV', hne⟩
      exact mem_biUnion hV' ⟨hV, hne⟩
  let Cl : Set (Set P) := ⋃ k, reach k
  have hCl : Cl.Countable := countable_iUnion fun k => (reach_fin k).countable
  let E : Set P := ⋃ V ∈ Cl, V
  have hEo : IsOpen E := isOpen_biUnion fun V hVC => by
    obtain ⟨k, hk⟩ := mem_iUnion.1 hVC
    exact (hV V (reach_sub k hk)).1
  have hEc : IsClosed E := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro p hp
    obtain ⟨V, hV𝒱, hpV⟩ := hmem p
    refine ⟨V, ?_, (hV V hV𝒱).1, hpV⟩
    intro q hq hqE
    simp only [E, mem_iUnion] at hqE
    obtain ⟨V', hV', hqV'⟩ := hqE
    obtain ⟨k, hk⟩ := mem_iUnion.1 hV'
    apply hp
    simp only [E, mem_iUnion]
    refine ⟨V, mem_iUnion.2 ⟨k + 1, ?_⟩, hpV⟩
    rw [reach_succ]
    exact ⟨hV𝒱, V', hk, q, hqV', hq⟩
  -- E is a union of horizontal lines
  have line : ∀ (y : B) (r r' : ℝ), ((r, y) : P) ∈ E → ((r', y) : P) ∈ E := by
    intro y r r' hr
    have hcl : IsClopen ((fun s : ℝ => ((s, y) : P)) ⁻¹' E) :=
      ⟨hEc.preimage (by fun_prop), hEo.preimage (by fun_prop)⟩
    rcases isClopen_iff.1 hcl with h | h
    · have : r ∈ (fun s : ℝ => ((s, y) : P)) ⁻¹' E := hr
      rw [h] at this; exact absurd this (notMem_empty _)
    · have : r' ∈ (fun s : ℝ => ((s, y) : P)) ⁻¹' E := by rw [h]; trivial
      exact this
  -- a cylinder inside V0 around the base point
  have hW0 : V0 ∈ 𝓝 (((0 : ℝ), (fun _ => (0 : D))) : P) := ((hV V0 hV0).1).mem_nhds hp0
  rw [mem_nhds_prod_iff] at hW0
  obtain ⟨u, hu, v, hv, huv⟩ := hW0
  obtain ⟨v', hv'v, hv'o, hyv'⟩ := mem_nhds_iff.1 hv
  obtain ⟨c, ⟨z, n0, rfl⟩, hxc, hcv⟩ :=
    (isTopologicalBasis_cylinders (fun _ : ℕ => D)).exists_subset_of_mem_open hyv' hv'o
  rw [← mem_cylinder_iff_eq.1 hxc] at hcv
  -- choice of cover indices
  have hR : ∀ V ∈ 𝒱, ∃ i : ℤ × B, V ⊆ A i := by
    intro V hV𝒱
    obtain ⟨-, _, ⟨i, rfl⟩, hVi⟩ := hV V hV𝒱
    exact ⟨i, hVi⟩
  choose! g hg using hR
  have hCl𝒱 : Cl ⊆ 𝒱 := by
    intro V hV
    obtain ⟨k, hk⟩ := mem_iUnion.1 hV
    exact reach_sub k hk
  have main : ∀ d : D, ∃ V ∈ Cl, (g V).2 n0 = d := by
    intro d
    let y : B := Function.update (fun _ => (0 : D)) n0 d
    have hy : y ∈ cylinder (fun _ => (0 : D)) n0 := update_mem_cylinder _ _ _
    have h0 : (((0 : ℝ), y) : P) ∈ E := by
      simp only [E, mem_iUnion]
      exact ⟨V0, mem_iUnion.2 ⟨0, rfl⟩, huv ⟨mem_of_mem_nhds hu, hv'v (hcv hy)⟩⟩
    have h1 := line y 0 ((n0 : ℝ) + 1) h0
    simp only [E, mem_iUnion] at h1
    obtain ⟨V, hVC, hmV⟩ := h1
    refine ⟨V, hVC, ?_⟩
    have hmA := hg V (hCl𝒱 hVC) hmV
    simp only [A, mem_prod, mem_Ioo] at hmA
    obtain ⟨⟨h1, h2⟩, hcyl⟩ := hmA
    have hint : (g V).1 = (n0 : ℤ) + 1 := by
      have a1 : ((g V).1 : ℝ) < ((n0 : ℤ) : ℝ) + 2 := by push_cast; linarith
      have a2 : ((n0 : ℤ) : ℝ) < ((g V).1 : ℝ) := by push_cast; linarith
      have b1 : (g V).1 < (n0 : ℤ) + 2 := by exact_mod_cast a1
      have b2 : (n0 : ℤ) < (g V).1 := by exact_mod_cast a2
      omega
    rw [hint] at hcyl
    have hlt : n0 < ((n0 : ℤ) + 1).natAbs := by omega
    have := (mem_cylinder_iff.1 hcyl) n0 hlt
    simp only [y, Function.update_self] at this
    exact this.symm
  choose φ hφC hφ using main
  have hinj : Function.Injective (fun d : D => (⟨φ d, hφC d⟩ : Cl)) := by
    intro d d' h
    have : φ d = φ d' := congrArg Subtype.val h
    rw [← hφ d, ← hφ d', this]
  have : Countable Cl := hCl.to_subtype
  exact not_countable hinj.countable

/-- The group: `ℝ × D^ℕ`, written multiplicatively. -/
abbrev G : Type := Multiplicative P

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1 in
/-- Verified resolution of TBE-OP-3223. -/
public theorem disproved : ¬ At321LocallyStronglyParacompactGroupStronglyParacompact := by
  intro h
  have := h G inferInstance (inferInstanceAs (T2Space P)) ?_
  · exact not_sp this
  · intro x
    refine ⟨Ioo ((Multiplicative.toAdd x).1 - 1) ((Multiplicative.toAdd x).1 + 1) ×ˢ (univ : Set B),
      isOpen_Ioo.prod isOpen_univ, ?_, ?_⟩
    · change (Multiplicative.toAdd x) ∈ _
      exact ⟨⟨by linarith, by linarith⟩, mem_univ _⟩
    · exact sp_closure _ _ (by linarith)

end TopologyByExample.OpenProblems.Solutions.TbeOp3223
