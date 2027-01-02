/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ZeroFlip
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ZeroPreservesColor
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.DecodeAction
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lifting simultaneous digit flips through the whole iteration

Each nonzero stage uses the same table of compact promises at a
generic filter and its image. Since the labels are fixed, moving a
code leaves its decoded value unchanged in the corresponding model.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy.Flip

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms

variable {V N N' : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
  [TransitiveModel N'] {D : Memory V} {Q : ForcingPoset V} {I L w : ZFSet.{u}}
  {hi : I ∈ V} {hl : L ∈ V} {hw : w ∈ V} {G : Set ZFSet.{u}}
  {C C' T T' R R' x y β : ZFSet.{u}}

theorem moves (hP : Q.P ⊆ (frame hi hl).W) (hm : (motion hi hl hw).Preserves Q)
    (hG : G ⊆ Q.P) :
    Decode.Moves V (alphabet (aleph1In V) I L) L (genericSet Q G)
      (genericSet Q ((motion hi hl hw).fn '' G)) (motion hi hl hw).fn (Equiv.refl _) := by
  have hH : (motion hi hl hw).fn '' G ⊆ Q.P := by
    rintro _ ⟨p, hp, rfl⟩
    exact (hm.mem _).2 (hG hp)
  refine Decode.Moves.of_syntax (m := (motion hi hl hw).fn) (b := Equiv.refl _) hi hl rfl
    (isLocal hi hl hw) (fun _ ↦ atom_mem hi hl hw)
    (motion_mem hi hl hw) (fun _ ↦ motion_eq hi hl hw) (fun _ ↦ Iff.rfl)
    (fun _ ↦ atom_label hi hl hw) ?_ ?_
  · exact fun _ h ↦ hP (hG ((mem_genericSet hG).1 h))
  intro p
  rw [mem_genericSet hH, mem_genericSet hG]
  exact ⟨fun ⟨_, hx, he⟩ ↦ (motion hi hl hw).fn.injective he ▸ hx, fun h ↦ ⟨_, h, rfl⟩⟩

/-- The colors in the two interpretations agree on the common set of Cantor points. -/
theorem same_table (hs : I ⊆ D.I) (ht : L ⊆ D.L) (hP : Q.P ⊆ (frame hi hl).W)
    (hQ : Q.P ⊆ master D) (hm : (motion hi hl hw).Preserves Q)
    (hG : G ⊆ Q.P) (he : N' = N)
    (hc : Formula.θ N (envCons C (envCons (genericSet Q G)
      (envCons β (Formula.ξ D (master D))))))
    (hc' : Formula.θ N' (envCons C' (envCons (genericSet Q ((motion hi hl hw).fn '' G))
      (envCons β (Formula.ξ D (master D))))))
    (hT : Rounds.Table N L C T) (hT' : Rounds.Table N' L C' T') : T = T' := by
  subst N'
  have hH : (motion hi hl hw).fn '' G ⊆ Q.P := by
    rintro _ ⟨p, hp, rfl⟩
    exact (hm.mem _).2 (hG hp)
  have h := ((Formula.theta_iff (master_mem D) hQ hG).1 hc).2
  have h' := ((Formula.theta_iff (master_mem D) hQ hH).1 hc').2
  apply table_eq hT hT'
  intro x hx
  ext a
  rw [h x hx a, h' x hx a]
  exact exists_congr fun l ↦ and_congr_right fun _ ↦ by rw [hue_eq hs ht hP hm hG]

/-- An equal table and fixed labels force equality of the two decoded values. -/
theorem product_order (hV : V ⊆ N) (he : N' = N) (hP : Q.P ⊆ (frame hi hl).W)
    (hm : (motion hi hl hw).Preserves Q) (hG : G ⊆ Q.P)
    (hL : L ∈ N) (hL' : L ∈ N') (ht : T ∈ N) (ht' : T' ∈ N') (heq : T = T')
    (hf : ZFSet.IsFunc L (ran T) T) (hf' : ZFSet.IsFunc L (ran T') T')
    (B : Book.Presentation N (frame hi hl).W R)
    (B' : Book.Presentation N' (frame hi hl).W R')
    (hb : B.Q = (Factor.array hL ht hf).product)
    (hb' : B'.Q = (Factor.array hL' ht' hf').product)
    (hv : ∀ x ∈ (frame hi hl).W, Decode.Value N (aleph1In V) L (genericSet Q G) T x (apply B.π x))
    (hv' : ∀ x ∈ (frame hi hl).W, Decode.Value N' (aleph1In V) L
      (genericSet Q ((motion hi hl hw).fn '' G)) T' x (apply B'.π x))
    (hx : x ∈ (frame hi hl).W) (hy : y ∈ (frame hi hl).W) :
    ZFSet.pair ((motion hi hl hw).fn x) ((motion hi hl hw).fn y) ∈ R' ↔
      ZFSet.pair x y ∈ R := by
  subst N' T'
  have hm' := motion_mem hi hl hw
  have hu (a) (ha : a ∈ (frame hi hl).W) :
      apply B.π a = apply B'.π ((motion hi hl hw).fn a) :=
    (moves hP hm hG).fixed_eq hV ha hL ht hf
      (trans B.Q.P_mem (apply_mem_codomain B.func ha))
      (trans B'.Q.P_mem (apply_mem_codomain B'.func ((hm' _).2 ha)))
      (hv _ ha) (hv' _ ((hm' _).2 ha))
  rw [B'.order _ ((hm' _).2 hx) _ ((hm' _).2 hy), B.order _ hx _ hy, hu _ hx, hu _ hy, hb, hb']

variable {M : CTM.{u}} {D : Memory M.carrier} {hi : I ∈ M.carrier} {hl : L ∈ M.carrier}
  (J : System D hi hl) (hs : I ⊆ D.I) (ht : L ⊆ D.L) (hw : w ∈ M.carrier)
  {α : ZFSet.{u}}

include hs ht

/-- Every initial segment of every restricted system admits the simultaneous flip. -/
theorem preserves (hα : α ∈ insert (frame hi hl).L (frame hi hl).L) :
    (motion hi hl hw).Preserves ((frame hi hl).poset J.book J.mem J.func α hα) := by
  refine Motion.preserves_stages (m := fun _ : Unit ↦ motion hi hl hw)
    (fun _ ↦ actsOn hi hl hw) J.mem J.func J.ccc ?_ α hα ()
  intro β hβ h _ G hg x hx y hy
  have hp : (J.cut hβ).P ⊆ (frame hi hl).W :=
    (frame hi hl).conds_mono (trans (frame hi hl).L_mem hβ) (frame hi hl).L_mem
      ((frame hi hl).L_ord.isTransitive _ hβ) |>.trans (sub hi hl)
  have hq : (J.cut hβ).P ⊆ master D := by
    intro p hm
    obtain ⟨hv, hsub, hf, hd⟩ := ((frame hi hl).mem_conds (trans (frame hi hl).L_mem hβ)).1 hm
    refine ((fullFrame D).mem_conds (fullFrame D).L_mem).2 ⟨hv, ?_, hf, hd⟩
    intro z hz
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.1 (hsub hz)
    exact ZFSet.pair_mem_prod.2 ⟨(frame hi hl).L_ord.mem_trans ha hβ,
      frame_mono hi hl D.memI D.memL hs ht hb⟩
  have hm : (motion hi hl hw).Preserves (J.cut hβ) := h ()
  have hg' : IsGeneric (J.cut hβ) ((motion hi hl hw).fn '' G) :=
    (hm.outer hp).isGeneric (J.ccc _ hβ) hg
  change ZFSet.pair _ _ ∈ J.order hβ ((motion hi hl hw).fn '' G) ↔
    ZFSet.pair x y ∈ J.order hβ G
  by_cases he : β = ∅
  · rw [J.zero hβ he hg', J.zero hβ he hg]
    exact Zero.flip_order hi hl hw hx hy
  obtain ⟨C, _, hc, T, hT, ht₀, B, hb, hv⟩ := J.product hβ he hg
  obtain ⟨C', _, hc', T', hT', ht₁, B', hb', hv'⟩ := J.product hβ he hg'
  have hN : (M.extend _ hg').carrier = (M.extend _ hg).carrier := extension_eq hp hm hg hg'
  have hV : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hV' : M.carrier ⊆ (M.extend _ hg').carrier := subset_genericExtension _ hg'.one_mem
  have htable := same_table hs ht hp hq hm hg.subset hN hc hc' ht₀ ht₁
  exact product_order hV hN hp hm hg.subset (hV hl) (hV' hl) hT hT' htable
    ht₀.func ht₁.func B B' hb hb' hv hv' hx hy

assert_standard_axioms preserves

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy.Flip
