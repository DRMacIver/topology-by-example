/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Tails
public import TopologyByExample.Forcing.Logic.Recursion

/-!
# A diagonal through decreasing cofinal subsets of ω

The diagonal consists of the first point of the kth set above k.
These choices are unique and first-order, even with nonstandard
indices. Each of the original sets contains a tail of this diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

variable (M : MembershipModel.{u})

/-- n is the first member of S strictly above k. -/
def FirstAfter (S k n : M.Domain) : Prop :=
  n ∈ S ∧ k ∈ n ∧ ∀ m ∈ S, k ∈ m → m = n ∨ n ∈ m

derive_membership FirstAfter

/-- A sequence decreases at every step. -/
def Decreases (w g : M.Domain) : Prop :=
  ∀ i ∈ w, ∀ j, M.Next i j → ∀ S T, M.Edge g i S → M.Edge g j T → T ⊆ S

derive_membership Decreases

/-- A bound on all states used below. -/
def cofinalSets [M.Has .separation] [M.Has .powerset] (w : M.Domain) : M.Domain :=
  M.cut (M.power w) (Cofinal M w)

variable {M} {w g i j k m n S T A : M.Domain}

theorem mem_cofinalSets [M.Has .separation] [M.Has .powerset] :
    S ∈ cofinalSets M w ↔ S ⊆ w ∧ Cofinal M w S :=
  mem_cut.trans (and_congr mem_power Iff.rfl)

variable [M.Has .extensionality] [M.Has .separation]

theorem Cofinal.firstAfter (h : Cofinal M w S) (hw : M.Naturals w) (hs : S ⊆ w)
    (hk : k ∈ w) : ∃ n, FirstAfter M S k n := by
  let a := M.cut S fun n => k ∈ n
  obtain ⟨x, hx, hkx⟩ := h k hk
  have hx' : x ∈ a := mem_cut.mpr ⟨hx, hkx⟩
  obtain ⟨n, hn, e⟩ := hw.least_member (subset_trans (cut_subset _ _ _) hs) ⟨x, hx'⟩
  obtain ⟨hn', hkn⟩ := mem_cut.mp hn
  exact ⟨n, hn', hkn, fun m hm hkm => (e m (mem_cut.mpr ⟨hm, hkm⟩)).imp_left Eq.symm⟩

/-- A canonical diagonal set. -/
def diagonal (w g : M.Domain) : M.Domain :=
  M.cut w fun n => ∃ k ∈ w, ∃ S, M.Edge g k S ∧ FirstAfter M S k n

omit [M.Has .extensionality] in
theorem mem_diagonal :
    n ∈ diagonal w g ↔ n ∈ w ∧ ∃ k ∈ w, ∃ S, M.Edge g k S ∧ FirstAfter M S k n :=
  mem_cut

omit [M.Has .extensionality] in
theorem diagonal_subset : diagonal w g ⊆ w := fun _ hn => (mem_diagonal.mp hn).1

variable [M.Has .powerset]

theorem diagonal_cofinal (hw : M.Naturals w) (hg : M.Maps w (cofinalSets M w) g) :
    Cofinal M w (diagonal w g) := by
  intro k hk
  obtain ⟨S, hs, he⟩ := hg.total hk
  obtain ⟨ss, cs⟩ := mem_cofinalSets.mp hs
  obtain ⟨n, hn⟩ := cs.firstAfter hw ss hk
  exact ⟨n, mem_diagonal.mpr ⟨ss _ hn.1, k, hk, S, he, hn⟩, hn.2.1⟩

variable [M.Has .pairing]

omit [M.Has .powerset] in
theorem Decreases.nested (h : Decreases M w g) (hw : M.Naturals w)
    (hg : M.Maps w A g) (hs : M.Edge g i S) (ht : M.Edge g j T) (hij : i ∈ j) : T ⊆ S := by
  refine hw.induction (P := fun k => i ∈ k → ∀ U, M.Edge g k U → U ⊆ S)
    (by set_definable) ?_ ?_ j (hg.source ht) hij T ht
  · exact fun _ hz hi => (hz _ hi).elim
  · intro k hk ih l hl hil U he
    obtain ⟨V, _, hv⟩ := hg.total hk
    have e := h k hk l hl V U hv he
    rcases hl.cases hil with rfl | hik
    · exact hg.unique hv hs ▸ e
    · exact subset_trans e (ih hik _ hv)

theorem Decreases.diagonal (h : Decreases M w g) (hw : M.Naturals w)
    (hg : M.Maps w (cofinalSets M w) g) (hs : M.Edge g i S) :
    OnTail M w (Topology.diagonal w g) fun n => n ∈ S := by
  have hi := hg.source hs
  obtain ⟨ss, cs⟩ := mem_cofinalSets.mp (hg.target hs)
  obtain ⟨m, hm, him⟩ := cs i hi
  have hmw := ss _ hm
  refine ⟨m, hmw, fun n hn hmn => ?_⟩
  obtain ⟨hnw, k, hk, T, ht, hn'⟩ := mem_diagonal.mp hn
  have forbid (hmt : m ∈ T) (hkm : k ∈ m) : False := by
    rcases hn'.2.2 m hmt hkm with rfl | hnm
    · exact hw.irrefl hnw hmn
    · exact hw.irrefl hnw (hw.transitive hnw hmn _ hnm)
  rcases hw.compare hi hk with e | e | e
  · exact h.nested hw hg hs ht e _ hn'.1
  · subst k
    exact (forbid (hg.unique hs ht ▸ hm) him).elim
  · exact (forbid (h.nested hw hg ht hs e _ hm) (hw.transitive hmw him _ e)).elim

end Topology

end TopologyByExample.Forcing.MembershipModel
