/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Topology.Perfect
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Small compact spaces are sequentially compact

Call a closed set a carrier for a subsequence when every open neighbourhood
of the set contains almost every term of the subsequence. This allows a
carrier to contain no terms at all. In the absence of convergent subsequences
every carrier splits into two disjoint carriers for possibly different
subsequences. A binary tree of splittings gives a continuum of points.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Filter Topology

namespace TopologyByExample.CompactSplitting

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every neighbourhood of the set contains almost every term indexed by `A`. -/
private def Carries (x : ℕ → X) (F : Set X) (A : Set ℕ) : Prop :=
  ∀ U, IsOpen U → F ⊆ U → {n | n ∈ A ∧ x n ∉ U}.Finite

private theorem Carries.sdiff {x : ℕ → X} {F : Set X} {A : Set ℕ} (hf : Carries x F A)
    {U : Set X} (ho : IsOpen U) : Carries x (F \ U) {n | n ∈ A ∧ x n ∉ U} := by
  intro V hv h
  refine (hf (V ∪ U) (hv.union ho) ?_).subset ?_
  · intro y hy
    exact or_iff_not_imp_right.mpr fun hu ↦ h ⟨hy, hu⟩
  · exact fun n hn ↦ ⟨hn.1.1, fun hm ↦ hn.2 (hm.resolve_right hn.1.2)⟩

private def Large (x : ℕ → X) (F : Set X) : Prop :=
  ∃ A : Set ℕ, A.Infinite ∧ Carries x F A

private theorem Large.nonempty {x : ℕ → X} {F : Set X} (h : Large x F) : F.Nonempty := by
  obtain ⟨A, ha, hc⟩ := h
  by_contra hn
  exact ha ((hc ∅ isOpen_empty (fun y hy ↦ (hn ⟨y, hy⟩).elim)).subset
    fun _ hn ↦ ⟨hn, notMem_empty _⟩)

private theorem split [CompactSpace X] {x : ℕ → X}
    (h : ∀ y, ∀ φ : ℕ → ℕ, StrictMono φ → ¬ Tendsto (x ∘ φ) atTop (𝓝 y))
    {F : Set X} (hc : IsClosed F) (hi : Large x F) :
    ∃ G ⊆ F, IsClosed G ∧ Large x G ∧ ∃ H ⊆ F, IsClosed H ∧ Large x H ∧ Disjoint G H := by
  classical
  obtain ⟨A, ha, hf⟩ := hi
  by_contra hn
  -- If a large subset fails to carry A, its missed terms give a disjoint second carrier.
  have promote (G : Set X) (hg : G ⊆ F) (hgc : IsClosed G) (hgl : Large x G) :
      Carries x G A := by
    intro V hv hgv
    by_contra hi
    exact hn ⟨G, hg, hgc, hgl, F \ V, sdiff_subset, hc.sdiff hv, ⟨_, hi, hf.sdiff hv⟩,
      disjoint_left.mpr fun _ hy hz ↦ hz.2 (hgv hy)⟩
  have miss (y : X) : ∃ U, IsOpen U ∧ y ∈ U ∧ {n | n ∈ A ∧ x n ∉ U}.Infinite := by
    by_contra! hh
    obtain ⟨φ, hφ, ht⟩ := exists_strictMono_tendsto_of_finite (x := x) (a := y) ha hh
    exact h y φ hφ ht
  choose U ho hu hm using miss
  -- Each removal leaves a carrier on the missed terms, hence on A by promotion.
  have shrink (s : Finset X) :
      ∃ G ⊆ F, IsClosed G ∧ Carries x G A ∧ ∀ y ∈ s, Disjoint G (U y) := by
    induction s using Finset.induction_on with
    | empty => exact ⟨F, subset_rfl, hc, hf, by simp⟩
    | @insert y s _ ih =>
      obtain ⟨G, hg, hgc, hga, hd⟩ := ih
      have hsub : G \ U y ⊆ F := sdiff_subset.trans hg
      have hcl := hgc.sdiff (ho y)
      refine ⟨_, hsub, hcl, promote _ hsub hcl ⟨_, hm y, hga.sdiff (ho y)⟩, ?_⟩
      intro z hz
      rcases Finset.mem_insert.mp hz with rfl | hz
      · exact disjoint_left.mpr fun _ hw ↦ hw.2
      · exact (hd z hz).mono_left sdiff_subset
  obtain ⟨s, hs⟩ := hc.isCompact.elim_finite_subcover U ho
    (fun y _ ↦ mem_iUnion.mpr ⟨y, hu y⟩)
  obtain ⟨G, hg, _, hga, hd⟩ := shrink s
  obtain ⟨z, hz⟩ := Large.nonempty (F := G) (x := x) ⟨_, ha, hga⟩
  obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.mp (hs (hg hz))
  exact disjoint_left.mp (hd y hy) hz hzy

/-- A binary tree of nested closed nonempty sets with disjoint siblings gives
a continuum of points. Countable compactness suffices along each branch. -/
public theorem of_splitting [CountablyCompactSpace X] (P : Set X → Prop)
    (nonempty : ∀ F, P F → F.Nonempty)
    (root : ∃ F, IsClosed F ∧ P F)
    (splits : ∀ F, IsClosed F → P F →
      ∃ G ⊆ F, IsClosed G ∧ P G ∧ ∃ H ⊆ F, IsClosed H ∧ P H ∧ Disjoint G H) :
    Cardinal.continuum ≤ Cardinal.mk X := by
  obtain ⟨F, hc, hp⟩ := root
  let I := {G : Set X // IsClosed G ∧ P G}
  have fork (i : I) : ∃ b : Bool → I, (∀ e, (b e).val ⊆ i.val) ∧
      Disjoint (b false).val (b true).val := by
    obtain ⟨G, hg, hgc, hgi, H, hh, hhc, hhi, hd⟩ := splits _ i.prop.1 i.prop.2
    refine ⟨fun e ↦ if e then ⟨H, hhc, hhi⟩ else ⟨G, hgc, hgi⟩, ?_, hd⟩
    intro e
    cases e
    · exact hg
    · exact hh
  choose b hb hd using fork
  let t (u : ℕ → Bool) : ℕ → I := Nat.rec ⟨F, hc, hp⟩ (fun n i ↦ b i (u n))
  have branch (u : ℕ → Bool) : ∃ x, ∀ n, x ∈ (t u n).val := by
    have hm : Antitone fun n ↦ (t u n).val := antitone_nat_of_succ_le fun n ↦ hb (t u n) (u n)
    by_contra! hn
    obtain ⟨n, h⟩ := isClosed_univ.isCountablyCompact.elim_directed_cover (fun n ↦ (t u n).valᶜ)
      (fun n ↦ (t u n).prop.1.isOpen_compl)
      (fun x _ ↦ mem_iUnion.mpr (hn x)) (fun i j ↦
        ⟨max i j, compl_subset_compl.mpr (hm (le_max_left _ _)),
          compl_subset_compl.mpr (hm (le_max_right _ _))⟩)
    obtain ⟨x, hx⟩ := nonempty _ (t u n).prop.2
    exact h (mem_univ x) hx
  choose f hf using branch
  have hfi : Function.Injective f := by
    intro u v he
    have step (n : ℕ) (ht : t u n = t v n) : u n = v n := by
      have hu : f u ∈ (b (t u n) (u n)).val := hf u (n + 1)
      have hv : f v ∈ (b (t v n) (v n)).val := hf v (n + 1)
      rw [he, ht] at hu
      cases h₁ : u n <;> cases h₂ : v n
      · rfl
      · rw [h₁] at hu
        rw [h₂] at hv
        exact (disjoint_left.mp (hd (t v n)) hu hv).elim
      · rw [h₁] at hu
        rw [h₂] at hv
        exact (disjoint_left.mp (hd (t v n)) hv hu).elim
      · rfl
    have eq (n : ℕ) : t u n = t v n := by
      induction n with
      | zero => rfl
      | succ n ih =>
        change b (t u n) (u n) = b (t v n) (v n)
        rw [step n ih, ih]
    exact funext fun n ↦ step n (eq n)
  have hl := Cardinal.lift_mk_le_lift_mk_of_injective hfi
  rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool,
    Cardinal.mk_nat, Cardinal.lift_uzero, Cardinal.lift_power, Cardinal.lift_ofNat,
    Cardinal.lift_aleph0] at hl
  exact hl

/-- A nonempty perfect subset splits in a Urysohn space. -/
public theorem scattered [CountablyCompactSpace X] [T25Space X]
    (hs : Cardinal.mk X < Cardinal.continuum) : ScatteredSpace X := by
  refine ⟨fun s hp ↦ ?_⟩
  by_contra hn
  apply not_le.mpr hs
  refine of_splitting (fun F ↦ Perfect F ∧ F.Nonempty) (fun _ h ↦ h.2)
    ⟨closure s, isClosed_closure, hp.perfect_closure, (ne_empty_iff_nonempty.mp hn).closure⟩ ?_
  intro F _ hf
  obtain ⟨G, H, ⟨hg, hgn, hgs⟩, ⟨hh, hhn, hhs⟩, hd⟩ := hf.1.splitting hf.2
  exact ⟨G, hgs, hg.isClosed, ⟨hg, hgn⟩, H, hhs, hh.isClosed, ⟨hh, hhn⟩, hd⟩

/-- Every compact space of size less than continuum is sequentially compact.
No separation hypothesis is required. -/
public theorem sequential [CompactSpace X]
    (hs : Cardinal.mk X < Cardinal.continuum) : SeqCompactSpace X := by
  refine ⟨fun x _ ↦ ?_⟩
  by_contra! h
  apply not_le.mpr hs
  refine of_splitting (Large x) (fun _ h ↦ h.nonempty)
    ⟨Set.univ, isClosed_univ, Set.univ, infinite_univ,
      fun _ _ hu ↦ finite_empty.subset fun n hn ↦ (hn.2 (hu (mem_univ _))).elim⟩ ?_
  exact fun _ ↦ split (fun y ↦ h y (mem_univ _))

/-- Every infinite compact space without injective convergent sequences has
cardinality at least the continuum. -/
public theorem lower [CompactSpace X] [Infinite X]
    (h : ¬ HasNontrivialConvergentSequence X) : Cardinal.continuum ≤ Cardinal.mk X := by
  by_contra! hs
  have := sequential hs
  let f := Infinite.natEmbedding X
  obtain ⟨a, _, φ, hφ, ht⟩ := isSeqCompact_univ (x := f) fun _ ↦ mem_univ _
  exact h ⟨⟨f ∘ φ, a, f.injective.comp hφ.injective, ht⟩⟩

/-- Every compact subspace of a space of size less than continuum without
injective convergent sequences is finite. -/
public theorem anticompact (hs : Cardinal.mk X < Cardinal.continuum)
    (h : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X := by
  refine ⟨fun K hk ↦ ?_⟩
  by_contra hi
  have : Infinite K := infinite_coe_iff.mpr hi
  have := isCompact_iff_compactSpace.mp hk
  refine (not_le.mpr hs) ((lower (X := K) ?_).trans (Cardinal.mk_le_of_injective
    Subtype.val_injective))
  rintro ⟨⟨f, x, hf, ht⟩⟩
  exact h ⟨⟨Subtype.val ∘ f, x.val, Subtype.val_injective.comp hf,
    (continuous_subtypeVal.tendsto x).comp ht⟩⟩

assert_standard_axioms of_splitting
assert_standard_axioms scattered
assert_standard_axioms sequential
assert_standard_axioms lower
assert_standard_axioms anticompact

end TopologyByExample.CompactSplitting
