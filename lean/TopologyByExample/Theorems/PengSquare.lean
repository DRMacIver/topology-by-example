/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Spaces.PengWu
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# A coordinate omega-cover of the Peng–Wu group

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter TopologicalSpace Topology
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- The single-row, two-column, positive-offset case of Peng and Wu's Theorem 9. -/
def PairOffset (c : Ω → Ω → ℕ) : Prop :=
  ∀ X : Set Ω, (∀ γ, ∃ α ∈ X, γ < α) → ∀ p : ℕ, 0 < p →
    ∃ A ⊆ X, (∀ γ, ∃ α ∈ A, γ < α) ∧
      ∀ γ : Ω, ∃ β ∈ X, ∃ δ ∈ X, γ < β ∧ γ < δ ∧
        ∀ α ∈ A, α < β → α < δ → c α δ = c α β + p


private theorem irr (α : Ω) : Irrational (theta α) := by
  rintro ⟨q,hq⟩
  let M := hull (theta '' Iio α)
  have h1 : (1 : ℝ) ∈ M := Submodule.subset_span (mem_insert _ _)
  have ht : theta α ∈ M := by simpa [Rat.smul_def,hq] using M.smul_mem q h1
  have h := theta_fresh α 1 one_ne_zero 0 M.zero_mem
  rw [one_smul,add_zero] at h
  exact h (Submodule.subset_span (mem_insert_of_mem _ ⟨_,ht,rfl⟩))

private theorem phase (α : Ω) :
    ∃ p : ℕ, 0 < p ∧ ∃ n : ℤ, 3/8 < theta α * p + n ∧ theta α * p + n < 5/8 := by
  have hd : Dense (AddSubgroup.closure ({theta α,1} : Set ℝ) : Set ℝ) :=
    dense_addSubgroupClosure_pair_iff.mpr (by simpa using irr α)
  obtain ⟨x,hx,hl,hu⟩ := hd.exists_between (show (3 : ℝ)/8 < 5/8 by norm_num)
  obtain ⟨m,n,rfl⟩ := AddSubgroup.mem_closure_pair.mp hx
  simp only [zsmul_eq_mul,mul_one] at hl hu
  rcases lt_trichotomy m 0 with hm|hm|hm
  · obtain ⟨p,hp⟩ := Int.eq_ofNat_of_zero_le (neg_pos.mpr hm).le
    have h : (p : ℝ) = -(m : ℝ) := by exact_mod_cast hp.symm
    refine ⟨p,by omega,1-n,?_⟩
    rw [h]
    push_cast
    constructor <;> nlinarith
  · subst m
    simp only [Int.cast_zero,zero_mul,zero_add] at hl hu
    have h1 : (0 : ℤ) < n := by exact_mod_cast (show (0 : ℝ) < n by linarith)
    have h2 : n < (1 : ℤ) := by exact_mod_cast (show (n : ℝ) < 1 by linarith)
    omega
  obtain ⟨p,rfl⟩ := Int.eq_ofNat_of_zero_le hm.le
  refine ⟨p,by omega,n,?_⟩
  simpa [mul_comm] using And.intro hl hu

private theorem thin :
    ∃ X : Set Ω, (∀ γ, ∃ α ∈ X, γ < α) ∧ ∃ p : ℕ, 0 < p ∧
      ∀ α ∈ X, ∀ β ∈ X, ∀ δ ∈ X,
        ∃ n : ℤ, 1/3 < theta α * p + theta δ - theta β + n ∧
          theta α * p + theta δ - theta β + n < 2/3 := by
  choose p hp h using phase
  let F (α : Ω) := (p α,⌊48 * theta α⌋)
  have he : ∃ z, ∀ γ, ∃ α ∈ {α | F α = z}, γ < α := by
    by_contra! hn
    choose g hg using hn
    obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable (countable_range g)
    obtain ⟨a,ha⟩ := exists_gt b
    exact ha.not_ge ((hg (F a) a rfl).trans (hb (mem_range_self _)))
  obtain ⟨z,hz⟩ := he
  obtain ⟨a,ha,_⟩ := hz ⊥
  refine ⟨_,hz,z.1,congrArg Prod.fst (show F a = z from ha) ▸ hp a,?_⟩
  intro α hα β hβ δ hδ
  obtain ⟨n,hn,hn'⟩ := h α
  have hx : p α = z.1 := congrArg Prod.fst hα
  have hy : ⌊48 * theta β⌋ = ⌊48 * theta δ⌋ :=
    congrArg Prod.snd ((show F β = z from hβ).trans (Eq.symm hδ))
  rw [hx] at hn hn'
  have h1 := Int.floor_le (48 * theta β)
  have h2 := Int.lt_floor_add_one (48 * theta β)
  rw [hy] at h1 h2
  exact ⟨n,by constructor <;> linarith [Int.floor_le (48 * theta δ),
    Int.lt_floor_add_one (48 * theta δ)]⟩

open Real in
private theorem wave_bound {x : ℝ} (hx : 1 / 3 < x) (hu : x < 1) :
    sin 3 ≤ wave x := by
  have hx' : 0 < x := by linarith
  have h1 : 1 ≤ x⁻¹ := (one_le_inv₀ hx').mpr hu.le
  have h3 : x⁻¹ < 3 := by rw [inv_lt_iff_one_lt_mul₀ hx']; linarith
  have hπ := pi_gt_three
  have hs : sin 3 ≤ sin x⁻¹ := by
    rw [← sin_pi_sub 3]
    rcases le_total x⁻¹ (π/2) with h|h
    · exact sin_le_sin_of_le_of_le_pi_div_two (by linarith) h (by linarith [pi_lt_four])
    rw [← sin_pi_sub x⁻¹]
    exact sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) (by linarith)
  exact hs.trans (le_mul_of_one_le_left (sin_pos_of_pos_of_lt_pi (by linarith)
    (h3.trans hπ)).le h1)

private theorem offset_bound {x y : ℝ} {n : ℤ} (h1 : 1 / 3 < y - x + n)
    (h2 : y - x + n < 2 / 3) :
    Real.sin 3 ≤ wave (Int.fract x) ∨ Real.sin 3 ≤ wave (Int.fract y) := by
  suffices 1/3 < Int.fract x ∨ 1/3 < Int.fract y from
    this.imp (fun h ↦ wave_bound h (Int.fract_lt_one _))
      (fun h ↦ wave_bound h (Int.fract_lt_one _))
  by_contra! h
  let k := ⌊y⌋ - ⌊x⌋ + n
  have he : (k : ℝ) = y - x + n + Int.fract x - Int.fract y := by
    simp only [k,Int.cast_add,Int.cast_sub,Int.fract]
    ring
  have hl : (0 : ℤ) < k := by
    exact_mod_cast (show (0 : ℝ) < k by linarith [h.2,Int.fract_nonneg x])
  have hu : k < (1 : ℤ) := by
    exact_mod_cast (show (k : ℝ) < 1 by linarith [h.1,Int.fract_nonneg y])
  omega

private theorem misses
    (h : PairOffset (osc (fun b a ↦ weight a b) traceBelow)) :
    ∃ A : Set Ω, (∀ γ, ∃ α ∈ A, γ < α) ∧ ∀ γ : Ω, ∃ u v : Space,
      ∀ α ∈ A, α ≤ γ → Real.sin 3 ≤ u.val α ∨ Real.sin 3 ≤ v.val α := by
  obtain ⟨X,hX,p,hp,hphase⟩ := thin
  obtain ⟨A,hA,hco,hB⟩ := h X hX p hp
  refine ⟨A,hco,fun γ ↦ ?_⟩
  obtain ⟨β,hβ,δ,hδ,hγ,hlt,ho⟩ := hB γ
  refine ⟨point β,point δ,fun α ha hle ↦ ?_⟩
  have hα := hle.trans_lt hγ
  obtain ⟨n,h1,h2⟩ := hphase α (hA ha) β hβ δ hδ
  change Real.sin 3 ≤ generator β α ∨ Real.sin 3 ≤ generator δ α
  rw [generator,generator,ite_eq_left hα,ite_eq_left (hle.trans_lt hlt),
    ho α ha hα (hle.trans_lt hlt),Nat.cast_add]
  exact offset_bound (n := n) (by linarith) (by linarith)

/-- Peng and Wu's two-column offset pattern obstructs the omega-cover property. -/
theorem not_omega_of_pairOffset
    (h : PairOffset (osc (fun b a ↦ weight a b) traceBelow)) :
    ¬CoverGames.CountableSubcover .omega Space := by
  intro hc
  obtain ⟨A,hA,hm⟩ := misses h
  let V (α : Ω) := {x : Space | x.val α < Real.sin 3}
  have legal : CoverGames.Legal .omega (V '' A) := by
    refine ⟨?_,?_,?_,?_⟩
    · obtain ⟨a,ha,_⟩ := hA ⊥
      exact ⟨_,a,ha,rfl⟩
    · rintro _ ⟨α,_,rfl⟩
      exact isOpen_lt ((continuous_apply α).comp continuous_subtypeVal) continuous_const
    · rintro _ ⟨α,ha,he⟩
      obtain ⟨u,v,huv⟩ := hm α
      have ht (x : Space) : x.val α < Real.sin 3 := show x ∈ V α by rw [he]; exact mem_univ _
      exact (huv α ha le_rfl).elim (not_le.mpr (ht u)) (not_le.mpr (ht v))
    intro s hs
    change s.Finite at hs
    choose b hb using bounded_support
    obtain ⟨γ,hγ⟩ := (hs.image b).bddAbove
    obtain ⟨α,ha,hlt⟩ := hA γ
    refine ⟨V α,mem_image_of_mem V ha,fun x hx ↦ ?_⟩
    change x.val α < Real.sin 3
    rw [hb x α ((hγ (mem_image_of_mem b hx)).trans hlt.le)]
    exact Real.sin_pos_of_pos_of_lt_pi (by norm_num) Real.pi_gt_three
  obtain ⟨W,hW,hw,hcov⟩ := hc.out _ legal
  have : Countable W := hw.to_subtype
  choose a ha he using fun w : W ↦ hW w.property
  obtain ⟨γ,hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  obtain ⟨u,v,huv⟩ := hm γ
  obtain ⟨w,hw',hs⟩ := hcov {u,v} (show ({u,v} : Set Space).Finite from toFinite _)
  let z : W := ⟨w,hw'⟩
  have hz : ({u,v} : Set Space) ⊆ V (a z) := (he z).symm ▸ hs
  exact (huv _ (ha z) (hγ (mem_range_self z))).elim (not_le.mpr (hz (.inl rfl)))
    (not_le.mpr (hz (.inr rfl)))

end TopologyByExample.PengWu
