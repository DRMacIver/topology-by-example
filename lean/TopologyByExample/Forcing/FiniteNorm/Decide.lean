/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Model

/-!
# Fusions which decide

There are fusions in a transitive model in which all parts at each stage belong to given dense
sets. We also find the part of a stage which lies above a given extension of the limit.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel
open FilterMiller hiding Good par par_mem CondOn OrderOn condOn_iff orderOn_iff condOn_pure
  orderOn_pure IsStep stepGraph mem_stepGraph cond_top realP_top le_top definable_order mem_P_iff
  cd_mem_P realP_of_mem exists_cond le_iff env env_mem

variable {V : Set ZFSet.{u}} [TransitiveModel V] {K : Pre → Prop} {p q r : Pre}
  {o v : Finset ℕ}

/-- The set representing a definable element of a numbered type is definable. -/
theorem _root_.TopologyByExample.Forcing.DefTerm.en {α : Type} [Coded α]
    {f : (ℕ → ZFSet.{u}) → α} (hf : Term V f) : DefTerm V (fun ρ ↦ en (f ρ)) := by
  refine ⟨fun ρ _ ↦ trans omega_mem (en_mem_omega _), ?_⟩
  have hω := omega_mem (M := V)
  have h1 : DefinablePred V (fun ρ ↦ ρ 0 ∈ ZFSet.omega) := by zfdef
  refine (h1.and hf).of_iff fun ρ _ ↦ ⟨fun ⟨h, h'⟩ ↦ ?_, fun h ↦ ?_⟩
  · rw [← h', en_de h]
  · rw [h]
    exact ⟨en_mem_omega _, de_en _⟩

/-- The part above a node is below the parts above its initial segments. -/
theorem above_anti {s u : Finset ℕ} (h : Ext s u) (p : Pre) : FLe (above u p) (above s p) :=
  ⟨⟨0, fun z hz _ ↦ ⟨z, ⟨hz.1, hz.2.anti h.1⟩, subset_rfl⟩⟩, fun _ ht ↦ ⟨ht.1, h.trans ht.2⟩⟩

/-- **Fusions which decide.** Let `D i t` be definable open sets such that every condition in the
class `K` with stem `t` has an extension in `K` with this stem in `D i t`. Then there is a fusion
in the model in which all parts of the stage `i + 1` belong to these sets. -/
theorem exists_decided_fusion (hK : DefP V K) (hreal : ∀ p, K p → RealP V p) (hcl : OpClosed K)
    {D : ℕ → Finset ℕ → Pre → Prop}
    (hD : DefinablePred V (fun ρ ↦ D (de ℕ (ρ 2)) (de (Finset ℕ) (ρ 1)) (dp (ρ 0))))
    (hopen : ∀ i t C C', K C → K C' → FCond C t → FCond C' t → FLe C' C → D i t C → D i t C')
    (hdense : ∀ i t C, K C → FCond C t → ∃ C', K C' ∧ FCond C' t ∧ FLe C' C ∧ D i t C')
    (hp : K p) (hpo : FCond p o) :
    ∃ (P : ℕ → Pre) (w : ℕ → ℕ), P 0 = p ∧ IsFusion o P w ∧ (∀ i, K (P i)) ∧
      (∀ i, ∀ t ∈ (P (i + 1)).S, (∀ a ∈ t, a < w (i + 1)) →
        D i t (part t (w (i + 1)) (P (i + 1)))) ∧
      PTerm V (fun ρ ↦ P (de ℕ (ρ 0))) ∧ Term V (fun ρ ↦ w (de ℕ (ρ 0))) := by
  obtain ⟨w₀, hw₀⟩ := exists_bound o
  have hD' (f : (ℕ → ZFSet.{u}) → ℕ) (t : (ℕ → ZFSet.{u}) → Finset ℕ) (P : (ℕ → ZFSet.{u}) → Pre)
      (hf : Term V f) (ht : Term V t) (hP : PTerm V P) :
      DefinablePred V (fun ρ ↦ D (f ρ) (t ρ) (P ρ)) := by
    have h : Definable3 V (fun x y z ↦ D (de ℕ x) (de (Finset ℕ) y) (dp z)) :=
      (hD.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    exact (h.app (.en hf) (.en ht) (.cd hP)).of_iff fun _ _ ↦ by simp only [de_en, dp_cd]
  obtain ⟨P, w, h0, -, hf, hKP, hG, hP, hw⟩ := exists_fusion hK hreal
    (G := fun i _ _ p' w' ↦ ∀ t ∈ p'.S, (∀ a ∈ t, a < w') → D i t (part t w' p'))
    (by pdef [hD', PTerm.part]) (fun i p w hp hpo ho ↦ by
      obtain ⟨p', w', h1, h2, h3, -, h4⟩ := exists_step (D := fun _ ↦ D i) hcl
        (fun _ ↦ hopen i) (fun _ ↦ hdense i) hp hpo ho i i (fun _ _ ↦ True)
        fun _ _ _ N _ _ _ _ _ hn _ _ _ _ _ ↦ ⟨N, subset_rfl, hn, fun _ _ _ _ ↦ trivial⟩
      exact ⟨p', w', h1, h2, h3, h4⟩) hp hpo hw₀
  exact ⟨P, w, h0, hf, hKP, hG, hP, hw⟩

/-- **Extensions of the limit.** For each number `n`, an extension of the limit has a node `u` which
meets a window with a number `i ≥ n` in `I`. The part above `u` is below the corresponding part of
the stage `i`. -/
theorem IsFusion.exists_node {P : ℕ → Pre} {w : ℕ → ℕ} {I : Set ℕ} (hf : IsFusion o P w)
    (hrv : FCond r v) (hle : FLe r (limit P w o I)) (n : ℕ) :
    ∃ i ∈ I, n < i ∧ ∃ u ∈ r.S, ∃ s ∈ (P (i + 1)).S, (∀ a ∈ s, a < w (i + 1)) ∧
      low (w i) s ∈ (P i).S ∧ low (w i) s ≠ s ∧ s ∈ (part (low (w i) s) (w i) (P i)).S ∧
      FLe (above u r) (above s (part (low (w i) s) (w i) (P i))) := by
  classical
  obtain ⟨m, hm⟩ := exists_bound o
  obtain ⟨u, hu, -, a, ha, hma⟩ := hrv.exists_longer hrv.stem (max m (w (n + 1)))
  have hao : a ∉ o := fun h ↦ absurd (hm a h) (not_lt.mpr ((le_max_left _ _).trans hma))
  obtain ⟨i, hi, hia, hai⟩ := (hle.sub hu).2 a ha hao
  have hni : n < i := Nat.lt_of_succ_lt_succ (hf.strictMono.lt_iff_lt.mp
    (((le_max_right _ _).trans hma).trans_lt hai))
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
  let s := low (w (j + 2)) u
  have hsa : a ∈ s := mem_low.mpr ⟨ha, hai⟩
  have hs : s ∈ (limit P w o I).S := hf.low_mem (hle.sub hu) (j + 1)
  have hsP := hs.1 (j + 1)
  have hsm : s ∈ (part (low (w (j + 1)) s) (w (j + 1)) (P (j + 1))).S := ⟨hsP, rfl⟩
  refine ⟨j + 1, hi, hni, u, hu, s, hs.1 _, fun _ ↦ lt_of_mem_low, (hf.step j).tidy s hsP,
    fun h ↦ ?_, hsm, ?_⟩
  · have := h ▸ hsa
    exact absurd (lt_of_mem_low this) (not_lt.mpr hia)
  · have h2 : FLe (above u r) (above u (part (low (w (j + 1)) u) (w (j + 1)) (P (j + 1)))) :=
      ((hle.trans (hf.limit_le I (j + 1))).above u).trans (above_le_part ha hia _)
    have h3 : low (w (j + 1)) s = low (w (j + 1)) u :=
      low_low (hf.strictMono (Nat.lt_succ_self _)).le u
    rw [h3]
    exact h2.trans (above_anti (low_ext _ _) _)

end TopologyByExample.Forcing.FiniteNorm
