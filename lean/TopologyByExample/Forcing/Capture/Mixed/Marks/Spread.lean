/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Promise
public import TopologyByExample.Forcing.TreePoset.Poset

/-!
# Free refinements of an ordinary promise

Once one tuple is free above all existing marks, the ordinary
spreading lemma gives free tuples avoiding any prescribed finite
set at every sufficiently high level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- A free member of an ordinary promise gives a uniform bound for
the finite avoidance requirement. -/
theorem spread_of_free (hz : Z ∈ proms V) (ha : a ∈ V) (hα : α ∈ aleph1In V)
    (hb : Bound a α) (hs : ZFSet.pair α s ∈ Z) (hsa : Free s a) :
    ∃ γ ∈ aleph1In V, ∀ β ∈ aleph1In V, γ ⊆ β →
      ∀ E : ZFSet.{u}, {c | c ∈ E}.Finite → ∃ t ∈ fins V,
        ZFSet.pair β t ∈ Z ∧ Free t a ∧ ∀ c ∈ t, c ∉ E := by
  obtain ⟨hzv, hzs, hzp⟩ := mem_proms.mp hz
  have hf := fins_mem (V := V)
  have hw := aleph1In_mem (M := V)
  have hv := trans hw hα
  let Y := ZFSet.sep (fun z ↦ ∃ β ∈ aleph1In V, ∃ t ∈ fins V,
    z = ZFSet.pair β t ∧ α ⊆ β ∧ Free t a) Z
  have hy : Y ∈ V := sep_mem_of_definable (by zfdef [def_free]) hzv
  have hyz : Y ⊆ Z := ZFSet.sep_subset
  have hys : Y ⊆ space V := fun _ h ↦ hzs (hyz h)
  have hey {β t} : ZFSet.pair β t ∈ Y ↔ ZFSet.pair β t ∈ Z ∧ α ⊆ β ∧ Free t a := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨h, _, _, _, _, he, hs⟩ ↦ ?_, fun ⟨h, h'⟩ ↦ ?_⟩
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h, hs⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_mem_prod.mp (hzs h)
    exact ⟨h, _, h₁, _, h₂, rfl, h'⟩
  have hyp : IsPromise V Y := by
    intro β hβ t ht h
    obtain ⟨h, hle, ht'⟩ := hey.mp h
    obtain ⟨hl, hup⟩ := hzp _ hβ _ ht h
    refine ⟨hl, fun γ hγ hβγ ↦ ?_⟩
    obtain ⟨u, hu, hu', hut⟩ := hup _ hγ hβγ
    exact ⟨_, hu, hey.mpr ⟨hu', fun _ h ↦ hβγ (hle h),
      ht'.above (hb.raise hle) hl (mem_fins.mp hu).1 hut⟩, hut⟩
  have hy' := mem_proms.mpr ⟨hy, hys, hyp⟩
  obtain ⟨γ, hγ, hγ'⟩ := exists_spread hy hys hyp ⟨_, hey.mpr ⟨hs, fun _ h ↦ h, hsa⟩⟩
  have hspread : Spread V ∅ {Y} γ := by
    intro W hW E hE
    obtain rfl := ZFSet.mem_singleton.mp hW
    obtain ⟨t, ht, ht', hte⟩ := hγ' E hE
    exact ⟨_, ht, ht', hte, fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  refine ⟨_, hγ, fun β hβ hle E hE ↦ ?_⟩
  have hE' : E ∩ nodes V ∈ fins V := mem_fins.mpr
    ⟨fun _ h ↦ (ZFSet.mem_inter.mp h).2, hE.subset fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
  have hsy : ({Y} : ZFSet.{u}) ⊆ proms V :=
    fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hy'
  obtain ⟨t, ht, ht', hte, -⟩ := hspread.raise hsy hγ
    (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) hβ hle _ (ZFSet.mem_singleton.mpr rfl) _ hE'
  exact ⟨_, ht, hyz ht', (hey.mp ht').2.2, fun c hc he ↦
    hte c hc (ZFSet.mem_inter.mpr ⟨he, (mem_fins.mp ht).1 hc⟩)⟩

/-- At this level one can also avoid any additional fixed finite set of nodes. -/
def Loose (P : ForcingPoset V) (Z a α : ZFSet.{u}) :=
  ∀ E ∈ fins V, ∀ p ∈ P.P, ∃ q ∈ P.P, P.Le q p ∧ ∃ s ∈ fins V,
    Gives Z q α s ∧ Free s a ∧ ∀ c ∈ s, c ∉ E

/-- This stronger requirement is first-order. -/
theorem def_loose (P : ForcingPoset V) : Definable3 V (Loose P) := by
  have hf := fins_mem (V := V)
  have hp := P.P_mem
  unfold Loose Gives
  zfdef [definable_le P, def_at, def_free]

end TopologyByExample.Forcing.CaptureMarks
