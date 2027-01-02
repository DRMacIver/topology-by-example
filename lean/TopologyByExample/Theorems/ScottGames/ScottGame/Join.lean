/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Windows

/-!
# Sobriety and coherence of the complete lattices

Each elementary test passed by a join is passed by some operand.
Apply finite intersection first to an irreducible closed set and then
to the opens in an ultrafilter. The latter shows that joins of limits
are again limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.SequentialScott.Tokens

namespace TopologyByExample.ScottGame.Columns

variable {P : System}

/-- A family of opens closed under finite intersection which contains
every open meeting A is a neighbourhood family at the join of A. -/
theorem join_nhds {A : Set (X P)} (hn : A.Nonempty)
    (G : Set (X P) → Prop) (hh : ∀ V, IsOpen V → (A ∩ V).Nonempty → G V)
    (hi : ∀ V W, IsOpen V → IsOpen W → G V → G W → G (V ∩ W))
    (hm : ∀ V W, V ⊆ W → G V → G W) {U} (ho : IsOpen U) (hu : sSup A ∈ U) :
    G U := by
  classical
  rcases (sSup A).pos.eq_or_lt with he | he
  · exact hh U ho ⟨_, hn.some_mem, (scott_open.mp ho).1 (least he.symm _) hu⟩
  obtain ⟨s, F, hs, hx, he⟩ := basis ho hu he
  apply hm _ _ he
  have ha : (A ∩ high P s).Nonempty := above hs.le hx.1
  have hb : ∀ a ∈ F, (A ∩ miss P a).Nonempty := by
    intro a ha
    by_contra hn
    exact hx.2 a ha (fun y hy ↦ by_contra fun ht ↦ hn ⟨y, hy, ht⟩)
  clear hx he
  induction F using Finset.induction_on with
  | empty =>
    rw [show basic P s ∅ = high P s by ext; simp [high, basic]]
    exact hh _ (open_high P _ hs.le) ha
  | @insert a F _ ih =>
    rw [show basic P s (insert a F) = basic P s F ∩ miss P a by
      ext; simp [basic, miss, and_left_comm, and_comm]]
    exact hi _ _ (open_basic P hs.le F) (open_miss _ _)
      (ih fun _ h ↦ hb _ (Finset.mem_insert_of_mem h))
      (hh _ (open_miss _ _) (hb a (Finset.mem_insert_self _ _)))

theorem generic {A : Set (X P)} (ha : IsIrreducible A) (hc : IsClosed A) :
    IsGenericPoint (sSup A) A := by
  have h : sSup A ∈ A := by
    apply closure_minimal Subset.rfl hc
    apply mem_closure_iff.mpr
    intro V hv he
    rw [inter_comm]
    exact join_nhds ha.1 (fun U ↦ (A ∩ U).Nonempty) (fun _ _ h ↦ h)
      ha.2 (fun _ _ h ↦ Set.Nonempty.mono (inter_subset_inter_right A h)) hv he
  refine Subset.antisymm (closure_minimal (singleton_subset_iff.mpr h) hc) fun _ hy ↦ ?_
  exact FirstCountableScott.specLE_iff_le.mpr (le_sSup hy)

instance : SoberSpace (X P) := by
  have : QuasiSober (X P) := ⟨fun h hc ↦ ⟨_, generic h hc⟩⟩
  exact ⟨⟩

instance : CoherentSpace (X P) where
  isCompact_inter K L hk sk hl sl := by
    apply isCompact_iff_ultrafilter_le_nhds'.mpr
    intro f hf
    obtain ⟨a, ha, he⟩ := isCompact_iff_ultrafilter_le_nhds'.mp hk f
      (Filter.mem_of_superset hf inter_subset_left)
    obtain ⟨b, hb, hg⟩ := isCompact_iff_ultrafilter_le_nhds'.mp hl f
      (Filter.mem_of_superset hf inter_subset_right)
    let A := ({a, b} : Set (X P))
    refine ⟨sSup A, ⟨isSaturated_iff_forall_specLE.mp sk _ ha _
      (FirstCountableScott.specLE_iff_le.mpr (le_sSup (mem_insert _ _))),
      isSaturated_iff_forall_specLE.mp sl _ hb _
      (FirstCountableScott.specLE_iff_le.mpr (le_sSup
        (mem_insert_of_mem _ (mem_singleton _))))⟩, ?_⟩
    apply le_nhds_iff.mpr
    intro U hu ho
    refine join_nhds (insert_nonempty _ _) (fun V ↦ V ∈ (f : Filter (X P))) ?_
      (fun _ _ _ _ ↦ Filter.inter_mem) (fun _ _ h hv ↦ mem_of_superset hv h) ho hu
    rintro V hv ⟨_, (rfl | heq), hx⟩
    · exact he (hv.mem_nhds hx)
    rw [mem_singleton_iff] at heq
    exact hg (hv.mem_nhds (heq ▸ hx))

instance : CompactSpace (X P) where
  isCompact_univ := by
    have he : (univ : Set (X P)) = saturation {⊥} := by
      symm
      exact eq_univ_of_forall fun x ↦ mem_saturation_iff.mpr
        ⟨_, mem_singleton _, FirstCountableScott.specLE_iff_le.mpr bot_le⟩
    rw [he]
    exact IsCompact.saturation isCompact_singleton

instance : BaireSpace (X P) := by
  have htop (U : Set (X P)) (ho : IsOpen U) (hn : U.Nonempty) : ⊤ ∈ U :=
    (scott_open.mp ho).1 le_top hn.some_mem
  constructor
  intro U hu hd
  exact dense_iff_inter_open.mpr fun V hv hn ↦ ⟨⊤, htop V hv hn, mem_iInter.mpr
    fun n ↦ htop _ (hu n) (hd n).nonempty⟩

end TopologyByExample.ScottGame.Columns
