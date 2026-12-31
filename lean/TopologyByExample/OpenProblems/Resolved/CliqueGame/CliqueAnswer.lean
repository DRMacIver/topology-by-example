/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CliqueGame.CliqueRefinement
public import TopologyByExample.OpenProblems.Resolved.CliqueGame.CliqueEscape

/-!
# A winning strategy at infinity without the meta-Lindelöf property

In the one-point compactification of the space of cliques, TWO can
avoid the compact set specified by any finite history. These choices
converge to the point at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CliqueSpace

open Point Opit2Ch01To17

local notation "P" => OnePoint Point
local notation "∞" => (OnePoint.infty : P)

theorem available {A : Set P} (h : A ∈ pointClusterFamilies ∞)
    (K : Set Point) (hk : IsCompact K) :
    ∃ z : Point, (z : P) ∈ A ∧ z ∉ K := by
  have ho : IsOpen (((↑) : Point → P) '' K)ᶜ :=
    OnePoint.isOpen_compl_image_coe.mpr ⟨hk.isClosed, hk⟩
  obtain ⟨p, hp, ha⟩ := mem_closure_iff.mp h.1 _ ho OnePoint.infty_notMem_image_coe
  obtain ⟨z, rfl⟩ := OnePoint.ne_infty_iff_exists.mp (show p ≠ ∞ from fun he ↦ h.2 (he ▸ ha))
  exact ⟨z, ha, fun hz ↦ hp (mem_image_of_mem _ hz)⟩

open Classical in
/-- Select any point outside the compact set forbidden by the previous points. -/
def chooseReply (n : ℕ) (v : Fin n → Point) (A : Set P) : Point :=
  if h : A ∈ pointClusterFamilies ∞ then
    (available h _ (forbid_compact n v)).choose
  else tip (fun _ ↦ 0)

/-- The responses to a sequence of moves by ONE. -/
def replies (A : ℕ → Set P) : ℕ → Point :=
  Nat.strongRec fun n f ↦ chooseReply n (fun i ↦ f i.val i.isLt) (A n)

theorem replies_eq (A : ℕ → Set P) (n : ℕ) :
    replies A n = chooseReply n (fun i ↦ replies A i.val) (A n) := by
  conv_lhs => unfold replies; rw [Nat.strongRec_eq]
  rfl

theorem replies_congr {A B : ℕ → Set P} (n : ℕ) (h : ∀ i ≤ n, A i = B i) :
    replies A n = replies B n := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    rw [replies_eq, replies_eq, h _ le_rfl]
    congr 1
    exact funext fun i ↦ ih _ i.isLt (fun j hj ↦ h j (hj.trans i.isLt.le))

theorem winning : TwoWinsG1 (pointClusterFamilies ∞) (pointConvergeFamilies ∞) := by
  let ext (n : ℕ) (v : Fin (n+1) → Set P) (i : ℕ) :=
    if hi : i < n+1 then v ⟨i, hi⟩ else ∅
  refine ⟨fun n v ↦ (replies (ext n v) n : P), fun A hA ↦ ?_⟩
  have he (n : ℕ) : replies (ext n (fun i ↦ A i.val)) n = replies A n :=
    replies_congr n fun i hi ↦ dite_eq_left (Nat.lt_succ_of_le hi)
  have hr (n : ℕ) : (replies A n : P) ∈ A n ∧
      replies A n ∉ forbid n (fun i ↦ replies A i.val) := by
    rw [replies_eq, chooseReply, dite_eq_left (hA n)]
    exact (available (hA n) _ (forbid_compact n _)).choose_spec
  simp only [he]
  refine ⟨fun n ↦ (hr n).1, ?_⟩
  intro U hU hu
  have hk := (OnePoint.isOpen_iff_of_mem hu).mp hU |>.2
  have hf := finite_compact_visits (replies A) (fun n ↦ (hr n).2) hk
  refine (hf.image fun n ↦ (replies A n : P)).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, hn, rfl⟩

/-- TBE-OP-0991 holds in ZFC. -/
theorem example_space : GruenhageLocallyCompactNonMetalindelofWinningTwoGame :=
  ⟨Point, inferInstance, inferInstance, not_compact, inferInstance, not_meta, winning⟩

end TopologyByExample.OpenProblems.Resolved.CliqueSpace
