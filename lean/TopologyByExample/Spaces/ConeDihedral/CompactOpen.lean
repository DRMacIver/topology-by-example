/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ConeDihedral.Space
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Inversion is discontinuous in the compact-open topology

Let `τₙ` be left translation by `t ^ (-2 ^ n) = (-2 ^ n, 1)`. In the compact-open topology on the
homeomorphism group of the cone-dihedral space, `τₙ` converges to the identity: every closed
set `C` is contained in a finite intersection of finite unions of subbasic sets, and smearing a
subbasic set `S` by the translations `t ^ q`, `q ∈ Q N`, gives subbasic sets decreasing to `S`, so
a compact set disjoint from `C` is eventually disjoint from `t ^ (2 ^ n) C`. The inverses
`τₙ⁻¹` do not converge to the identity: `τₙ⁻¹` maps the point `(-2 ^ n, 1)` of the compact set
`K` to the identity. Hence inversion is not continuous.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Pointwise

namespace TopologyByExample.ConeDihedral

open TopologyByExample.ConeIntegers

/-! ### Smearing -/

/-- The union of the translates `t ^ q S`, `q ∈ Q N`. -/
def smear (S : Set Pt) (N : ℕ) : Set Pt := {x | ∃ q ∈ Q N, (⟨x.z - q, x.d⟩ : Pt) ∈ S}

theorem smear_piece (L : Set ℤ) (h : DihedralGroup 0) (N : ℕ) :
    smear (piece L h) N = piece (L + Q N) h := by
  ext x
  simp only [smear, piece, mem_ofPred_eq, Set.mem_add]
  constructor
  · rintro ⟨q, hq, hl, rfl⟩
    exact ⟨⟨_, hl, q, hq, by ring⟩, rfl⟩
  · rintro ⟨⟨l, hl, q, hq, hlq⟩, rfl⟩
    exact ⟨q, hq, by rw [← hlq]; simpa using hl, rfl⟩

theorem smear_gadget (L : Set ℤ) (h : DihedralGroup 0) (k N : ℕ) :
    smear (gadget L h k) N = gadget (L + Q N) h k := by
  ext x
  simp only [smear, gadget, mem_ofPred_eq, Set.mem_add]
  constructor
  · rintro ⟨q, hq, a, ha, hl, hd⟩
    exact ⟨a, ha, ⟨_, hl, q, hq, by ring⟩, hd⟩
  · rintro ⟨a, ha, ⟨l, hl, q, hq, hlq⟩, hd⟩
    exact ⟨q, hq, a, ha, by
      have : x.z - q - a.z = l := by linarith
      rw [this]
      exact hl, hd⟩

theorem IsSub.isSub_smear {S : Set Pt} (hS : IsSub S) (N : ℕ) : IsSub (smear S N) := by
  rcases hS with ⟨L, h, hL, rfl⟩ | ⟨L, h, k, hL, rfl⟩
  · rw [smear_piece]
    exact isSub_piece (hL.add_Q N) h
  · rw [smear_gadget]
    exact isSub_gadget (hL.add_Q N) h k

theorem smear_anti (S : Set Pt) {M N : ℕ} (h : M ≤ N) : smear S N ⊆ smear S M := by
  rintro x ⟨q, hq, hx⟩
  exact ⟨q, Q_antitone h hq, hx⟩

theorem mem_smear_of_mem {S : Set Pt} {x : Pt} {N n : ℕ} (hn : N ≤ n)
    (hx : (⟨x.z - 2 ^ n, x.d⟩ : Pt) ∈ S) : x ∈ smear S N :=
  ⟨_, two_pow_mem_Q hn, hx⟩

/-- A pigeonhole principle: if for every `N` some element of a finite set satisfies a property
antitone in `N`, then one element satisfies it for every `N`. -/
theorem exists_forall_of_antitone {α : Type*} {s : Set α} (hs : s.Finite) {P : α → ℕ → Prop}
    (hP : ∀ a M N, M ≤ N → P a N → P a M) (h : ∀ N, ∃ a ∈ s, P a N) : ∃ a ∈ s, ∀ N, P a N := by
  classical
  by_contra hne
  push Not at hne
  choose! f hf using hne
  obtain ⟨a, ha, hPa⟩ := h (hs.toFinset.sup f)
  exact hf a ha (hP a _ _ (Finset.le_sup ((Set.Finite.mem_toFinset hs).2 ha)) hPa)

theorem IsSub.mem_of_forall_mem_smear {S : Set Pt} (hS : IsSub S) {x : Pt}
    (hx : ∀ N, x ∈ smear S N) : x ∈ S := by
  rcases hS with ⟨L, h, hL, rfl⟩ | ⟨L, h, k, hL, rfl⟩
  · simp only [smear_piece] at hx
    exact ⟨iInter_add_Q_subset hL (mem_iInter.2 fun N ↦ (hx N).1), (hx 0).2⟩
  · simp only [smear_gadget] at hx
    obtain ⟨a, -, ha⟩ := exists_forall_of_antitone (finite_fibre (h⁻¹ * x.d))
      (P := fun a N ↦ a ∈ A k ∧ x.z - a.z ∈ L + Q N ∧ x.d = h * a.d)
      (fun a M N hMN ⟨h1, h2, h3⟩ ↦ ⟨h1, Set.add_subset_add_left (Q_antitone hMN) h2, h3⟩)
      fun N ↦ by
        obtain ⟨a, ha, hl, hd⟩ := hx N
        exact ⟨a, ⟨A_antitone (Nat.zero_le k) ha, by rw [hd, inv_mul_cancel_left]⟩, ha, hl, hd⟩
    exact ⟨a, (ha 0).1, iInter_add_Q_subset hL (mem_iInter.2 fun N ↦ (ha N).2.1), (ha 0).2.2⟩

/-! ### The translations `t ^ (-2 ^ n)` converge to the identity -/

/-- A compact set disjoint from a closed set `C` is eventually disjoint from `t ^ (2 ^ n) C`. -/
theorem eventually_notMem {Kc C : Set Pt} (hK : IsCompact Kc) (hC : IsClosed C)
    (hKC : Disjoint Kc C) : ∃ N, ∀ n, N ≤ n → ∀ x ∈ Kc, (⟨x.z - 2 ^ n, x.d⟩ : Pt) ∉ C := by
  classical
  have hsep : ∀ y : Kc, ∃ I : Finset (Set Pt), (∀ S ∈ I, IsSub S) ∧ C ⊆ ⋃₀ (I : Set (Set Pt)) ∧
      y.val ∉ ⋃₀ (I : Set (Set Pt)) :=
    fun y ↦ exists_finset_isSub hC (Set.disjoint_left.1 hKC y.property)
  choose I hIsub hCI hyI using hsep
  -- the closed sets `E y ⊇ C` avoiding `y`
  let E : Kc → Set Pt := fun y ↦ ⋃ S ∈ I y, S
  have hE : ∀ y, IsClosed (E y) := fun y ↦
    isClosed_biUnion_finset fun S hS ↦ IsSub.isClosed (hIsub y S hS)
  have hEsUnion : ∀ y, E y = ⋃₀ (I y : Set (Set Pt)) := fun y ↦ by simp [E, sUnion_eq_biUnion]
  obtain ⟨u, hu⟩ := hK.elim_finite_subfamily_closed E hE <| Set.disjoint_left.2 fun x hx hxE ↦
    hyI ⟨x, hx⟩ (by rw [← hEsUnion]; exact mem_iInter.1 hxE ⟨x, hx⟩)
  -- the smeared closed sets
  let F : ℕ → Set Pt := fun N ↦ ⋂ y ∈ u, ⋃ S ∈ I y, smear S N
  have hF : ∀ N, IsClosed (F N) := fun N ↦ isClosed_biInter fun y _ ↦
    isClosed_biUnion_finset fun S hS ↦ (IsSub.isSub_smear (hIsub y S hS) N).isClosed
  have hFanti : Antitone F := fun M N hMN ↦ biInter_mono subset_rfl fun y _ ↦
    biUnion_mono subset_rfl fun S _ ↦ smear_anti S hMN
  obtain ⟨N, hN⟩ := hK.elim_directed_family_closed F hF (Set.disjoint_left.2 fun x hx hxF ↦ by
      refine Set.disjoint_left.1 hu hx (mem_iInter₂.2 fun y hy ↦ ?_)
      obtain ⟨S, hS, hxS⟩ := exists_forall_of_antitone (s := (I y : Set (Set Pt)))
        (Finset.finite_toSet _) (P := fun S N ↦ x ∈ smear S N)
        (fun S M N hMN hx ↦ smear_anti S hMN hx)
        fun N ↦ by
          obtain ⟨S, hS, hxS⟩ := mem_iUnion₂.1 (mem_iInter₂.1 (mem_iInter.1 hxF N) y hy)
          exact ⟨S, hS, hxS⟩
      exact mem_iUnion₂.2 ⟨S, hS, IsSub.mem_of_forall_mem_smear (hIsub y S hS) hxS⟩)
    hFanti.directed_ge
  refine ⟨N, fun n hn x hx hxC ↦ Set.disjoint_left.1 hN hx (mem_iInter₂.2 fun y hy ↦ ?_)⟩
  obtain ⟨S, hS, hxS⟩ := hCI y hxC
  exact mem_iUnion₂.2 ⟨S, hS, mem_smear_of_mem hn hxS⟩

/-- Left translation by `t ^ (-2 ^ n)`. -/
def shift (n : ℕ) : Pt ≃ₜ Pt := mulLeftHomeo ⟨-(2 : ℤ) ^ n, 1⟩

theorem tendsto_shift :
    letI : TopologicalSpace (Pt ≃ₜ Pt) := compactOpenHomeoTopology Pt
    Tendsto shift atTop (𝓝 (Homeomorph.refl Pt)) := by
  let _ : TopologicalSpace (Pt ≃ₜ Pt) := compactOpenHomeoTopology Pt
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
  intro Kc hK U hU hKU
  obtain ⟨N, hN⟩ := eventually_notMem hK hU.isClosed_compl
    (Set.disjoint_left.2 fun x hx hxU ↦ hxU (hKU hx))
  filter_upwards [eventually_ge_atTop N] with n hn x hx
  by_contra hxU
  refine hN n hn x hx ?_
  change (⟨x.z - 2 ^ n, x.d⟩ : Pt) ∉ U
  convert hxU using 2
  change _ = (⟨-(2 : ℤ) ^ n, 1⟩ : Pt) * x
  ext <;> simp [sub_eq_neg_add]

theorem shift_symm_kpt (n : ℕ) : (shift n).symm (kpt n) = 1 := by
  change (⟨-(2 : ℤ) ^ n, 1⟩ : Pt)⁻¹ * kpt n = 1
  ext <;> simp [kpt]

/-- Inversion is not continuous in the compact-open topology. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup Pt := by
  rintro ⟨-, hsymm⟩
  let _ : TopologicalSpace (Pt ≃ₜ Pt) := compactOpenHomeoTopology Pt
  have hsymm' : Continuous fun f : Pt ≃ₜ Pt ↦ f.symm := hsymm
  have h := (hsymm'.tendsto (Homeomorph.refl Pt)).comp tendsto_shift
  let W : Set (Pt ≃ₜ Pt) := {f | MapsTo f K ({1}ᶜ)}
  have hW : IsOpen W := isOpen_induced
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_K isClosed_singleton.isOpen_compl)
  have hmem : (Homeomorph.refl Pt).symm ∈ W := fun x hx hx1 ↦ one_notMem_K (by
    rw [← (show x = 1 from hx1)]
    exact hx)
  obtain ⟨n, hn⟩ := (h.eventually_mem (hW.mem_nhds hmem)).exists
  exact hn ⟨n, rfl⟩ (shift_symm_kpt n)

end TopologyByExample.ConeDihedral
