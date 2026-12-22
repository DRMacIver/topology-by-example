/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.SeparableHereditarilyParacompact
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.NoetherianValues
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.ExtremallyDisconnected
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Compact subsets in hereditarily paracompact extremally disconnected spaces

Clopens partition each compact set into finitely many classes. To see that
one class is relatively open, remove it and refine the clopen cover of what
remains. A sequence escaping all finite subcovers would have alternating
terms separated by a clopen, contrary to local finiteness away from that class.
Each subset of one class is compact, so every subset of a compact set is compact.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StoneClasses

variable {X : Type*} [TopologicalSpace X] [ExtremallyDisconnected X]

/-- In an extremally disconnected space, alternate members of a disjoint
sequence of open sets can be separated by one clopen. -/
private theorem alternate (U : ℕ → Set X) (ho : ∀ n, IsOpen (U n))
    (hd : ∀ i j, i < j → Disjoint (U i) (U j)) :
    ∃ W : Set X, IsClopen W ∧ (∀ n, U (2 * n) ⊆ W) ∧ (∀ n, U (2 * n + 1) ⊆ Wᶜ) := by
  let V := ⋃ n, U (2 * n)
  have hv : IsOpen V := isOpen_iUnion fun n ↦ ho _
  refine ⟨closure V, ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ hv⟩,
    fun n ↦ (subset_iUnion (fun k ↦ U (2 * k)) n).trans subset_closure, ?_⟩
  intro n x hx hmem
  obtain ⟨y, hy, hV⟩ := mem_closure_iff.mp hmem _ (ho _) hx
  obtain ⟨k, hk⟩ := mem_iUnion.mp hV
  rcases lt_or_gt_of_ne (by omega : 2 * k ≠ 2 * n + 1) with h | h
  · exact disjoint_left.mp (hd _ _ h) hk hy
  · exact disjoint_left.mp (hd _ _ h) hy hk

variable [HereditarilyParacompactSpace X]

/-- The clopen class of any point is relatively open on every compact set. -/
public theorem isolate {K : Set X} (hk : IsCompact K) (p : X) :
    ∃ W : Set X, IsClopen W ∧ p ∈ W ∧
      ∀ x ∈ K ∩ W, ∀ U : Set X, IsClopen U → x ∈ U → p ∈ U := by
  classical
  let I := {U : Set X // IsClopen U ∧ p ∉ U}
  let S := {x ∈ K | ∃ i : I, x ∈ i.val}
  have : ParacompactSpace S := HereditarilyParacompactSpace.out S
  let U (i : I) : Set S := Subtype.val ⁻¹' i.val
  have hU : ∀ i, IsOpen (U i) := fun i ↦ i.property.1.isOpen.preimage continuous_subtypeVal
  have hc : ⋃ i, U i = univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr x.property.2
  obtain ⟨V, -, hV, hlf, hVU⟩ := precise_refinement U hU hc
  by_cases h : ∃ i : I, S ⊆ i.val
  · obtain ⟨i, hi⟩ := h
    refine ⟨i.valᶜ, i.property.1.compl, i.property.2, ?_⟩
    intro x hx A ha hxa
    by_contra hp
    exact hx.2 (hi ⟨hx.1, ⟨A, ha, hp⟩, hxa⟩)
  have step (i : I) : ∃ x : S, x.val ∉ i.val := by
    by_contra! he
    exact h ⟨i, fun x hx ↦ he ⟨x, hx⟩⟩
  choose pick miss using step
  choose j hj using fun i ↦ mem_iUnion.mp (hV.symm ▸ mem_univ (pick i) : pick i ∈ ⋃ j, V j)
  let add (i : I) : I :=
    ⟨i.val ∪ (j i).val, i.property.1.union (j i).property.1,
      fun hp ↦ hp.elim i.property.2 (j i).property.2⟩
  let a : ℕ → I := Nat.rec ⟨∅, isClopen_empty, notMem_empty _⟩ (fun _ i ↦ add i)
  let x (n : ℕ) := pick (a n)
  let b (n : ℕ) := j (a n)
  have hxb (n) : x n ∈ V (b n) := hj _
  have hmono : Monotone (fun n ↦ (a n).val) :=
    monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have prev {m n : ℕ} (hlt : m < n) : (b m).val ⊆ (a n).val :=
    subset_union_right.trans (hmono (show m + 1 ≤ n from hlt))
  have hi : Function.Injective b := by
    suffices ht : ∀ m n, m < n → b m ≠ b n by
      exact fun m n he ↦ (lt_trichotomy m n).elim (fun h ↦ (ht m n h he).elim)
        (fun h ↦ h.resolve_right fun h ↦ ht n m h he.symm)
    intro m n hlt he
    have hm : (x n).val ∈ (b m).val := he.symm ▸ hVU _ (hxb n)
    exact miss (a n) (prev hlt hm)
  have avoid (i : I) : ∀ᶠ n in atTop, (x n).val ∉ i.val := by
    have hcompact : IsCompact (U i) := by
      rw [Subtype.isCompact_iff]
      have he : Subtype.val '' U i = K ∩ i.val := by
        ext z
        exact ⟨by rintro ⟨y, hy, rfl⟩; exact ⟨y.property.1, hy⟩,
          fun hz ↦ ⟨⟨z, hz.1, i, hz.2⟩, hz.2, rfl⟩⟩
      rw [he]
      exact hk.inter_right i.property.1.isClosed
    have hfin := hlf.finite_nonempty_inter_compact hcompact
    rw [← Nat.cofinite_eq_atTop]
    exact (hfin.preimage hi.injOn).eventually_cofinite_notMem.mono
      fun n hn hx ↦ hn ⟨x n, hxb n, hx⟩
  let R (n : ℕ) := (b n).val ∩ (a n).valᶜ
  have ho (n) : IsOpen (R n) :=
    (b n).property.1.isOpen.inter (a n).property.1.isClosed.isOpen_compl
  have hr (n) : (x n).val ∈ R n := ⟨hVU _ (hxb n), miss (a n)⟩
  have hdis (m n) (hlt : m < n) : Disjoint (R m) (R n) :=
    disjoint_left.mpr fun _ hm hn ↦ hn.2 (prev hlt hm.1)
  obtain ⟨W, hw, heven, hodd⟩ := alternate R ho hdis
  exfalso
  by_cases hp : p ∈ W
  · obtain ⟨n, hn⟩ := eventually_atTop.1 (avoid ⟨Wᶜ, hw.compl, not_not.mpr hp⟩)
    exact hn (2 * n + 1) (by omega) (hodd n (hr (2 * n + 1)))
  · obtain ⟨n, hn⟩ := eventually_atTop.1 (avoid ⟨W, hw, hp⟩)
    exact hn (2 * n) (by omega) (heven n (hr (2 * n)))

/-- For an open cover of a single clopen membership class, refine locally finitely
on the open union. Each member of the refinement meeting the class has every
point of the class in its closure, so only finitely many such members occur. -/
public theorem compact_class
    {A : Set X}
    (ha : ∀ x ∈ A, ∀ y ∈ A, ∀ U : Set X, IsClopen U → x ∈ U → y ∈ U) :
    IsCompact A := by
  classical
  rcases A.eq_empty_or_nonempty with he | ⟨a, ha'⟩
  · rw [he]
    exact isCompact_empty
  refine isCompact_iff_finite_subcover.mpr fun {ι} U ho hc ↦ ?_
  let Y := ⋃ i, U i
  have hy : IsOpen Y := isOpen_iUnion ho
  have : ParacompactSpace Y := HereditarilyParacompactSpace.out Y
  obtain ⟨V, hv, hvc, hlf, hs⟩ :=
    precise_refinement (fun i ↦ (Subtype.val : Y → X) ⁻¹' U i)
      (fun i ↦ (ho i).preimage continuous_subtypeVal)
      (by rw [← preimage_iUnion]; exact eq_univ_of_forall fun x ↦ x.property)
  let p : Y := ⟨a, hc ha'⟩
  refine ⟨(hlf.closure.point_finite p).toFinset, ?_⟩
  intro x hx
  let q : Y := ⟨x, hc hx⟩
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hvc q
  refine mem_iUnion₂.mpr ⟨i, (Set.Finite.mem_toFinset _).mpr ?_, hs i hi⟩
  change p ∈ closure (V i)
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  have hop := hy.isOpenEmbedding_subtypeVal.isOpenMap _ (hv i)
  exact ha x hx a ha' _ ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ hop⟩
    (subset_closure ⟨q, hi, rfl⟩)

private def block (p : X) := {x | ∀ U : Set X, IsClopen U → x ∈ U → p ∈ U}

omit [ExtremallyDisconnected X] [HereditarilyParacompactSpace X] in
private theorem self (p : X) : p ∈ block p := fun _ _ h ↦ h

omit [ExtremallyDisconnected X] [HereditarilyParacompactSpace X] in
private theorem same {p x y : X} (hx : x ∈ block p) (hy : y ∈ block p)
    {U : Set X} (ho : IsClopen U) (h : x ∈ U) : y ∈ U := by
  by_contra hn
  exact hy Uᶜ ho.compl hn (hx U ho h)

/-- Every subset of a compact set is compact. -/
public theorem compact_subset {K A : Set X} (hk : IsCompact K) (ha : A ⊆ K) :
    IsCompact A := by
  choose W hw hp he using isolate hk
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover W (fun x ↦ (hw x).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hp x⟩)
  have heq : A = ⋃ p ∈ F, A ∩ W p := by
    refine Subset.antisymm ?_ (iUnion₂_subset fun _ _ ↦ inter_subset_left)
    intro x hx
    obtain ⟨p, hpf, hxp⟩ := mem_iUnion₂.mp (hF (ha hx))
    exact mem_iUnion₂.mpr ⟨p, hpf, hx, hxp⟩
  rw [heq]
  refine F.isCompact_biUnion fun p _ ↦ compact_class ?_
  intro x hx y hy U ho h
  exact same (p := p) (he p x ⟨ha hx.1, hx.2⟩) (he p y ⟨ha hy.1, hy.2⟩) ho h

/-- Compact saturated sets have compact intersection, without separation axioms. -/
public theorem coherent : CoherentSpace X :=
  ⟨fun _ _ hk _ _ _ ↦ compact_subset hk inter_subset_left⟩

/-- In the compact case the entire space is Noetherian. -/
public theorem noetherian [CompactSpace X] : NoetherianSpace X :=
  noetherianSpace_iff_isCompact.mpr fun _ ↦ compact_subset isCompact_univ (subset_univ _)

/-- Unique sequential limits force all compact sets to be finite, since
a Noetherian subspace with unique sequential limits is finite. -/
public theorem anticompact [UniqueSequentialLimitsSpace X] : AnticompactSpace X := by
  refine ⟨fun K hk ↦ ?_⟩
  have : NoetherianSpace K := noetherianSpace_iff_isCompact.mpr fun A ↦ by
    rw [Subtype.isCompact_iff]
    exact compact_subset hk (image_subset_iff.mpr fun x _ ↦ x.property)
  have : UniqueSequentialLimitsSpace K := by
    constructor
    intro u a b ha hb
    exact Subtype.ext (UniqueSequentialLimitsSpace.eq_of_tendsto
      ((continuous_subtypeVal.tendsto a).comp ha)
      ((continuous_subtypeVal.tendsto b).comp hb))
  exact finite_coe_iff.mp NoetherianValues.finite

variable [CompactlyCoherentSpace X]

private theorem open_block (p : X) : IsOpen (block p) := by
  apply CompactlyCoherentSpace.isOpen_iff.mpr
  intro K hk
  obtain ⟨W, hw, hp, he⟩ := isolate hk p
  have heq : (Subtype.val : K → X) ⁻¹' block p = Subtype.val ⁻¹' W := by
    ext x
    exact ⟨fun h ↦ same (self p) h hw hp, fun h ↦ he _ ⟨x.property, h⟩⟩
  rw [heq]
  exact hw.isOpen.preimage continuous_subtypeVal

/-- The open parts of clopen membership classes form a connected neighbourhood basis. -/
public theorem locally_connected : LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x U hu ↦ ?_
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  let A := block x ∩ V
  have hA : IsOpen A := (open_block x).inter ho
  have hxA : x ∈ A := ⟨self x, hx⟩
  refine ⟨A, inter_subset_right.trans hv, hA, hxA, ⟨⟨x, hxA⟩, ?_⟩⟩
  rintro B C hB hC - ⟨y, hy, hyB⟩ ⟨z, hz, hzC⟩
  have hcl : IsClopen (closure B) := ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ hB⟩
  have hzc := same hy.1 hz.1 hcl (subset_closure hyB)
  obtain ⟨w, ⟨hw, hwC⟩, hwB⟩ := mem_closure_iff.mp hzc _ (hA.inter hC) ⟨hz, hzC⟩
  exact ⟨w, hw, hwB, hwC⟩

assert_standard_axioms isolate
assert_standard_axioms compact_subset
assert_standard_axioms coherent
assert_standard_axioms noetherian
assert_standard_axioms anticompact
assert_standard_axioms compact_class
assert_standard_axioms locally_connected

end TopologyByExample.StoneClasses
