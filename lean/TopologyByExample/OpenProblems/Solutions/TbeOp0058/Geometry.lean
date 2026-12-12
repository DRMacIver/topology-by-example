/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0058.Paths

/-!
# Geometric hypotheses from walks and clopen cuts

A compact tree gives the required stable sets of leaves when it has no infinite
ray and finite walks inside clopen sets can be detected by clopen cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph

variable {V : Type} [TopologicalSpace V] (G : RootedGraph V)

/-- Closed subsets in distinct components of an induced clopen graph
can be separated by an ambient clopen set with no edges across the cut. -/
def Cuts : Prop :=
  ∀ A B W : Set V, IsClosed A → IsClosed B → IsClopen W → Disjoint A W → Disjoint B W →
    (∀ x ∈ A, ∀ (n : ℕ) (p : ℕ → V), G.Walk x n p → p n ∈ B → ∃ i ≤ n, p i ∈ W) →
    ∃ U : Set V, IsClopen U ∧ A ⊆ U ∧ Disjoint B U ∧
      ∀ x ∉ W, ∀ y ∉ W, G.adj x y → (x ∈ U ↔ y ∈ U)

variable {G}

private theorem propagate {α : Type*} {a : V → α} {W : Set V}
    (h : ∀ x ∉ W, ∀ y ∉ W, G.adj x y → a x = a y)
    {x : V} {n : ℕ} {p : ℕ → V} (hp : G.Walk x n p) (hw : ∀ i ≤ n, p i ∉ W) :
    a x = a (p n) := by
  induction n with
  | zero => rw [hp.1]
  | succ n ih =>
    exact (ih (hp.trunc (by omega)) (fun _ hi ↦ hw _ (Nat.le_succ_of_le hi))).trans
      (h _ (hw n (by omega)) _ (hw _ le_rfl) (hp.2 n (Nat.lt_succ_self n)))

namespace Paths

variable (t : G.Paths) [T2Space V]

include t in
/-- Hitting a clopen set with the root path is an open condition. -/
theorem open_hitting (hc : G.Cuts) (W : Set V) (hw : IsClopen W) :
    IsOpen {x | ∃ y ∈ W, G.ancestor y x} := by
  rw [isOpen_iff_forall_mem_open]
  rintro x ⟨y, hy, hyx⟩
  by_cases ho : G.root ∈ W
  · exact ⟨univ, fun z _ ↦ ⟨G.root, ho, (t.unavoidable z _).mpr
      fun _ _ hp _ ↦ ⟨0, Nat.zero_le _, hp.1⟩⟩, isOpen_univ, mem_univ _⟩
  by_cases hx : x ∈ W
  · exact ⟨W, fun z hz ↦ ⟨z, hz, t.refl z⟩, hw.isOpen, hx⟩
  have h : ∀ u ∈ ({G.root} : Set V), ∀ (n : ℕ) (p : ℕ → V),
      G.Walk u n p → p n ∈ ({x} : Set V) → ∃ i ≤ n, p i ∈ W := by
    rintro u (rfl : u = G.root) n p hp he
    obtain ⟨i, hi, hiy⟩ := (t.unavoidable _ _).mp hyx n p hp he
    exact ⟨i, hi, hiy.symm ▸ hy⟩
  obtain ⟨U, hu, hou, hxu, hedge⟩ :=
    hc {G.root} {x} W isClosed_singleton isClosed_singleton hw
      (disjoint_singleton_left.mpr ho) (disjoint_singleton_left.mpr hx) h
  refine ⟨Uᶜ, ?_, hu.compl.isOpen, disjoint_singleton_left.mp hxu⟩
  intro z hz
  obtain ⟨p, hp, he⟩ := t.shortest z
  by_contra hn
  have havoid (i : ℕ) (hi : i ≤ t.height z) : p i ∉ W :=
    fun e ↦ hn ⟨p i, e, he ▸ t.along hp (by rw [he]) i _ hi le_rfl⟩
  have hmem := propagate (a := fun v ↦ v ∈ U)
    (fun v hv w hw' e ↦ propext (hedge v hv w hw' e)) hp havoid
  rw [he] at hmem
  exact hz (Eq.mp hmem (hou (mem_singleton _)))

variable [CompactSpace V] [SecondCountableTopology V] [ZeroDimensionalSpace V]

/-- On a smaller clopen patch of leaves, the first exit varies continuously. -/
theorem refine_patch {K S M : Set V} (hK : IsClosed K) (hS : S.Finite) (hd : G.Down S)
    (ho : G.root ∈ S) (hm : G.Leaves K M) (hdis : Disjoint S M) :
    ∃ N ⊆ M, G.Leaves K N ∧ ContinuousOn (t.first S) (K ∩ N) := by
  obtain ⟨C, hc, hcov, hrel, _⟩ := t.levels
  obtain ⟨A, ham, ha, hka, n, hn⟩ :=
    clopen_refinement hK hm.clopen.isOpen hm.meets C hc (by rw [hcov]; exact subset_univ _)
  let : LocallyCompactSpace ↥(Sᶜ) := hS.isClosed.isOpen_compl.locallyCompactSpace
  obtain ⟨D, hd', he⟩ :=
    isSigmaCompact_iff_sigmaCompactSpace.mpr (inferInstance : SigmaCompactSpace ↥(Sᶜ))
  let B := ⋃ s ∈ S, {y | G.adj s y}
  have hb : IsClosed B := hS.isClosed_biUnion fun s _ ↦
    (show IsClosed ((fun y ↦ (s, y)) ⁻¹' {p | G.adj p.1 p.2}) from
      G.closed.preimage (continuous_const.prodMk continuous_id))
  let R (i : ℕ) := {p : V × V | p.2 ∈ C n ∧ G.ancestor p.1 p.2} ∩
    Prod.fst ⁻¹' (D i ∩ B)
  have hr (i : ℕ) : IsCompact (R i) :=
    ((hrel n).inter (((hd' i).isClosed.inter hb).preimage continuous_fst)).isCompact
  have hcover : K ∩ A ⊆ ⋃ i, Prod.snd '' R i := by
    intro x hx
    have hx' : x ∉ S := disjoint_right.mp hdis (ham hx.2)
    obtain ⟨hu, hv, s, hs, hsx⟩ := (t.first_iff hd ho hx' _).mp rfl
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show t.first S x ∈ ⋃ i, D i by rw [he]; exact hv)
    exact mem_iUnion.mpr ⟨i, (t.first S x, x), ⟨⟨hn hx, hu⟩, hi,
      mem_iUnion₂.mpr ⟨s, hs, hsx⟩⟩, rfl⟩
  obtain ⟨N, hna, hnc, hnk, i, hi⟩ :=
    clopen_refinement hK ha.isOpen hka _ (fun j ↦ ((hr j).image continuous_snd).isClosed) hcover
  have hnm := hna.trans ham
  refine ⟨N, hnm, ⟨hnc, hnk, ?_⟩, ?_⟩
  · intro y hy
    exact hm.terminal y ⟨hy.1, hnm hy.2⟩
  have unique (p : V × V) (hp : p ∈ R i) (hx : p.2 ∈ K ∩ N) : t.first S p.2 = p.1 := by
    have hx' : p.2 ∉ S := disjoint_right.mp hdis (hnm hx.2)
    have hy : p.1 ∈ Sᶜ := he ▸ mem_iUnion.mpr ⟨i, hp.2.1⟩
    obtain ⟨s, hs, hsy⟩ := mem_iUnion₂.mp hp.2.2
    exact (t.first_iff hd ho hx' p.1).mpr ⟨hp.1.2, hy, s, hs, hsy⟩
  rw [continuousOn_iff_isClosed]
  intro T ht
  refine ⟨Prod.snd '' (R i ∩ Prod.fst ⁻¹' T),
    (((hr i).inter_right (ht.preimage continuous_fst)).image continuous_snd).isClosed, ?_⟩
  ext x
  constructor
  · rintro ⟨hxt, hx⟩
    obtain ⟨p, hp, rfl⟩ := hi hx
    have hpt : p.1 ∈ T := (unique p hp hx) ▸ (show t.first S p.2 ∈ T from hxt)
    exact ⟨⟨p, ⟨hp, hpt⟩, rfl⟩, hx⟩
  · rintro ⟨⟨p, ⟨hp, hpt⟩, rfl⟩, hx⟩
    exact ⟨show t.first S p.2 ∈ T by rw [unique p hp hx]; exact hpt, hx⟩

/-- All geometric requirements of the retraction construction follow from
the path axioms, absence of rays and detection of connectivity by cuts. -/
noncomputable def geometry (hc : G.Cuts)
    (hwf : WellFounded fun q p ↦ G.ancestor p q ∧ ¬ G.ancestor q p) : G.Geometry where
  first := t.first
  image_down := fun K f hd _ hf he ↦ t.image_down K f hd hf he
  no_ray := hwf
  outside := fun _ _ _ _ _ h ↦ (t.first_spec h).1.2
  on_path := fun _ _ _ _ _ h ↦ (t.first_spec h).1.1
  earliest := fun _ _ _ _ _ h ↦ (t.first_spec h).2
  abundant := fun _ hk hd _ hi _ hf ↦ abundant_of_no_ray t.refl t.trans t.finite
    t.antisymm hwf t.levels (t.open_hitting hc) hk hd hi hf
  refine := fun _ _ _ hk _ _ hs hd ho hm hdis ↦ t.refine_patch hk hs hd ho hm hdis
  cut := by
    intro S _ hd ho A B W ha hb hw hsw haw hbw hne
    apply hc A B W ha hb hw haw hbw
    intro x hx n p hp hpn
    by_contra! hn
    have havo : ∀ i ≤ n, p i ∉ S := fun i hi h ↦ hn i hi (hsw h)
    exact hne x hx _ hpn (propagate (a := t.first S)
      (fun _ hu _ hv ↦ t.first_edge hd ho hu hv) hp havo)

end Paths
end TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph
