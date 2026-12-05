import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_1
open Set Topology
namespace Engelking

universe u v

/-- Index type for the net of an ultrafilter `U`: members of `U`, ordered by reverse inclusion
(a larger index means a smaller set). -/
private abbrev UltIdx {X : Type u} (U : Ultrafilter X) : Type u :=
  OrderDual {A : Set X // A ∈ U}

/-- The set attached to an index of the ultrafilter net. -/
private def ultSet {X : Type u} {U : Ultrafilter X} (σ : ULift.{v} (UltIdx U)) : Set X :=
  (OrderDual.ofDual σ.down).1

private theorem ultSet_mem {X : Type u} {U : Ultrafilter X} (σ : ULift.{v} (UltIdx U)) :
    ultSet σ ∈ U :=
  (OrderDual.ofDual σ.down).2

private theorem ultSet_nonempty {X : Type u} {U : Ultrafilter X} (σ : ULift.{v} (UltIdx U)) :
    (ultSet σ).Nonempty :=
  Ultrafilter.nonempty_of_mem (ultSet_mem σ)

/-- Directedness of the ultrafilter index: the intersection of two members of `U` is again
a member, and it is above both of them. -/
private instance ultIdx_isDirected {X : Type u} {U : Ultrafilter X} :
    IsDirected (ULift.{v} (UltIdx U)) (· ≤ ·) where
  directed a b :=
    ⟨ULift.up (OrderDual.toDual ⟨ultSet a ∩ ultSet b, Filter.inter_mem (ultSet_mem a) (ultSet_mem b)⟩),
      Set.inter_subset_left, Set.inter_subset_right⟩

/-- The net indexed by the members of an ultrafilter, with a chosen point in each member. -/
private noncomputable def ultNet {X : Type u} (U : Ultrafilter X) : Net.{u, max u v} X where
  Idx := ULift.{v} (UltIdx U)
  pt σ := (ultSet_nonempty σ).some
  nonempty := ⟨ULift.up (OrderDual.toDual ⟨univ, Filter.univ_mem⟩)⟩

/-- A cluster point of the ultrafilter net is a limit of the ultrafilter. -/
private theorem ultrafilter_le_nhds_of_isCluster {X : Type u} [TopologicalSpace X]
    (U : Ultrafilter X) (x : X) (hx : (ultNet.{u, v} U).IsCluster x) :
    (U : Filter X) ≤ 𝓝 x := by
  have hopen : ∀ O : Set X, IsOpen O → x ∈ O → O ∈ U := by
    intro O hO hxO
    by_contra hnot
    have hc : Oᶜ ∈ U := Ultrafilter.compl_mem_iff_notMem.2 hnot
    obtain ⟨σ, hσ, hpt⟩ := hx O ⟨hO, hxO⟩ (ULift.up (OrderDual.toDual ⟨Oᶜ, hc⟩))
    have hsub : ultSet σ ⊆ Oᶜ := hσ
    exact hsub (ultSet_nonempty σ).some_mem hpt
  intro V hV
  obtain ⟨O, hOV, hOo, hxO⟩ := mem_nhds_iff.1 hV
  exact Filter.mem_of_superset (hopen O hOo hxO) hOV

/-- Engelking 3.1.23. A Hausdorff space is compact exactly when every net in it has a cluster point.
Nets are the glossary's `Net.{u, max u v} X`, indexed in a universe at least as large as `X`
(decision D5). "Cluster point" is `Net.IsCluster`. -/
theorem isCompactSpace_iff_forall_net_exists_isCluster {X : Type u} [TopologicalSpace X] [T2Space X] :
    IsCompactSpace X ↔ ∀ S : Net.{u, max u v} X, ∃ x : X, S.IsCluster x := by
  constructor
  · intro hX S
    have hc : CompactSpace X := (Engelking.isCompactSpace_iff.1 hX).2
    obtain ⟨x, hx⟩ := exists_clusterPt_of_compactSpace (Filter.map S.pt Filter.atTop)
    exact ⟨x, Net.isCluster_iff_mapClusterPt.2 hx⟩
  · intro h
    refine Engelking.isCompactSpace_iff.2 ⟨inferInstance, ⟨isCompact_iff_ultrafilter_le_nhds.2 fun U _ => ?_⟩⟩
    obtain ⟨x, hx⟩ := h (ultNet U)
    exact ⟨x, mem_univ x, ultrafilter_le_nhds_of_isCluster U x hx⟩

end Engelking
