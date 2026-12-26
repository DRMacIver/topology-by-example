/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
import Mathlib.SetTheory.Cardinal.Order

/-!
# An open surjection without local sections

Suppose every nonempty clopen part of a compact totally disconnected Hausdorff space
contains disjoint open sets with no clopen separator. There is an open continuous
surjection onto this space from another compact totally disconnected Hausdorff space
that admits no continuous section over any nonempty clopen set.

Well-order the clopens. At each stage a branch guesses, by a clopen, where a binary
coordinate at the current node takes the value true. A correct guess can prescribe
another bit attached to the branch. A continuous section would give a branch whose
guesses are all correct, making the latter bit separate two inseparable open sets.
The projection is open because two branches can make different guesses at only one
common node.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.WeakCover

private abbrev Letter (Q : Type) [TopologicalSpace Q] := {U : Set Q // IsClopen U}
private abbrev Branch (Q : Type) [TopologicalSpace Q] := Letter Q → Letter Q
private abbrev Node (Q : Type) [TopologicalSpace Q] :=
  Σ j : Letter Q, (k : Letter Q) → WellOrderingRel k j → Letter Q

private abbrev Pair (Q : Type) := {g : Set Q × Set Q // Disjoint g.1 g.2}
private abbrev Test (Q : Type) [TopologicalSpace Q] := Branch Q × Pair Q
private abbrev Cube (Q : Type) [TopologicalSpace Q] :=
  Q × (Node Q → Bool) × (Test Q → Bool)

variable {Q : Type} [TopologicalSpace Q]

private def prefixAt (b : Branch Q) (j : Letter Q) : Node Q := ⟨j, fun k _ ↦ b k⟩

private def splitNodes (b c : Branch Q) : Set (Node Q) :=
  {n | prefixAt b n.1 = n ∧ prefixAt c n.1 = n ∧ b n.1 ≠ c n.1}

private theorem splitNodes_subsingleton (b c : Branch Q) : (splitNodes b c).Subsingleton := by
  have before {m n : Node Q} (hm : m ∈ splitNodes b c) (hn : n ∈ splitNodes b c)
      (hlt : WellOrderingRel m.1 n.1) : False := by
    have he : prefixAt b n.1 = prefixAt c n.1 := hn.1.trans hn.2.1.symm
    exact hm.2.2 (congrFun (congrFun (eq_of_heq (Sigma.mk.inj he).2) m.1) hlt)
  intro m hm n hn
  have he : m.1 = n.1 := WellOrderingRel.isWellOrder.trichotomous m.1 n.1
    (before hm hn) (before hn hm)
  exact hm.1.symm.trans ((congrArg (prefixAt b) he).trans hn.1)

private theorem diagonal (c : Node Q → Letter Q) :
    ∃ b : Branch Q, ∀ j, b j = c (prefixAt b j) := by
  have wf : WellFounded (WellOrderingRel (α := Letter Q)) := WellOrderingRel.isWellOrder.wf
  let step (j : Letter Q) (old : ∀ k, WellOrderingRel k j → Letter Q) := c ⟨j, old⟩
  exact ⟨wf.fix step, fun j ↦ WellFounded.fix_eq wf step j⟩

private def side (g : Pair Q) (t : Bool) : Set Q := cond t g.val.1 g.val.2

/-- At a node on the test branch the guess is the next clopen specified by the branch.
Where the guess is correct, the test bit records the side containing the stage clopen. -/
private def obeys (x : Cube Q) (d : Test Q) (n : Node Q) : Prop :=
  prefixAt d.1 n.1 = n → x.1 ∈ n.1.val → (x.2.1 n = true ↔ x.1 ∈ (d.1 n.1).val) →
    ∀ t, n.1.val ⊆ side d.2 t → x.2.2 d = t

private def points (Q : Type) [TopologicalSpace Q] : Set (Cube Q) :=
  {x | ∀ d n, obeys x d n}

private theorem stable_mem (q : Q) (c : Letter Q) :
    ∀ᶠ y in 𝓝 q, y ∈ c.val ↔ q ∈ c.val := by
  by_cases h : q ∈ c.val
  · filter_upwards [c.property.isOpen.mem_nhds h] with y hy
    exact iff_of_true hy h
  · filter_upwards [c.property.isClosed.isOpen_compl.mem_nhds h] with y hy
    exact iff_of_false hy h

private theorem stable (x : Cube Q) (d : Test Q) (n : Node Q) :
    ∀ᶠ y in 𝓝 x, obeys y d n ↔ obeys x d n := by
  have hp : Continuous fun y : Cube Q ↦ y.2.1 n :=
    (continuous_apply n).comp (continuous_fst.comp continuous_snd)
  have hz : Continuous fun y : Cube Q ↦ y.2.2 d :=
    (continuous_apply d).comp (continuous_snd.comp continuous_snd)
  have hq : Tendsto Prod.fst (𝓝 x) (𝓝 x.1) := continuous_fst.continuousAt
  have h : ∀ᶠ y in 𝓝 x, y.2.1 n = x.2.1 n :=
    hp.continuousAt ((isOpen_discrete {x.2.1 n}).mem_nhds rfl)
  have h' : ∀ᶠ y in 𝓝 x, y.2.2 d = x.2.2 d :=
    hz.continuousAt ((isOpen_discrete {x.2.2 d}).mem_nhds rfl)
  filter_upwards [h, h', hq.eventually (stable_mem x.1 n.1),
    hq.eventually (stable_mem x.1 (d.1 n.1))] with y hy hy' hm hm'
  simp only [obeys, hy, hy', hm, hm']

private theorem isClosed_points : IsClosed (points Q) := by
  rw [← isOpen_compl_iff, isOpen_iff_eventually]
  intro x hx
  obtain ⟨d, n, hn⟩ : ∃ d n, ¬ obeys x d n := by
    by_contra! h
    exact hx h
  exact (stable x d n).mono fun _ he hy ↦ hn (he.mp (hy d n))

private noncomputable def defaultBit (q : Q) (d : Test Q) : Bool := by
  classical
  exact decide (q ∈ d.2.val.1)

private theorem defaultBit_eq (q : Q) (d : Test Q) (t : Bool) (ht : q ∈ side d.2 t) :
    defaultBit q d = t := by
  classical
  cases t
  · have h : q ∉ d.2.val.1 := fun h ↦ disjoint_left.mp d.2.property h ht
    simp [defaultBit, h]
  · exact decide_eq_true ht

private def proj (x : points Q) := x.val.1

private theorem surjective_proj : Function.Surjective (proj (Q := Q)) := by
  intro q
  exact ⟨⟨(q, fun _ ↦ false, defaultBit q), fun d _ _ h _ t ht ↦
    defaultBit_eq q d t (ht h)⟩, rfl⟩

/-- Away from the first divergences, one bit defeats every prescribed test at that node. -/
private theorem extend_bits (q : Q) (p : Node Q → Bool) (z : Test Q → Bool)
    (E : Set (Node Q)) (D : Set (Test Q))
    (hs : ∀ d ∈ D, ∀ e ∈ D, splitNodes d.1 e.1 ⊆ E)
    (ho : ∀ d ∈ D, ∀ n ∈ E, obeys (q, p, z) d n) :
    ∃ p' z', (q, p', z') ∈ points Q ∧ EqOn p' p E ∧ EqOn z' z D := by
  classical
  have pick (n : Node Q) : ∃ t : Bool, (n ∈ E → t = p n) ∧
      (n ∉ E → ∀ d ∈ D, prefixAt d.1 n.1 = n → ¬ (t = true ↔ q ∈ (d.1 n.1).val)) := by
    by_cases hn : n ∈ E
    · exact ⟨p n, fun _ ↦ rfl, fun h ↦ (h hn).elim⟩
    by_cases h : ∃ e ∈ D, prefixAt e.1 n.1 = n
    · obtain ⟨e, he, hen⟩ := h
      refine ⟨decide (q ∉ (e.1 n.1).val), fun h ↦ (hn h).elim, fun _ d hd hdn ↦ ?_⟩
      have heq : d.1 n.1 = e.1 n.1 := by
        by_contra hne
        exact hn (hs d hd e he ⟨hdn, hen, hne⟩)
      rw [heq]
      simp
    exact ⟨false, fun h ↦ (hn h).elim, fun _ d hd hdn ↦ (h ⟨d, hd, hdn⟩).elim⟩
  choose p' hp hp' using pick
  let z' (d : Test Q) := if d ∈ D then z d else defaultBit q d
  refine ⟨p', z', ?_, fun n hn ↦ hp n hn, fun d hd ↦ ite_eq_left hd⟩
  intro d n hdn hq he t ht
  by_cases hd : d ∈ D
  · by_cases hn : n ∈ E
    · change z' d = t
      rw [show z' d = z d from ite_eq_left hd]
      change p' n = true ↔ q ∈ (d.1 n.1).val at he
      rw [hp n hn] at he
      exact ho d hd n hn hdn hq he t ht
    exact (hp' n hn d hd hdn he).elim
  exact (show z' d = defaultBit q d from ite_eq_right hd).trans (defaultBit_eq q d t (ht hq))

private theorem finite_support {ι : Type} {x : ι → Bool} {U : Set (ι → Bool)}
    (hu : U ∈ 𝓝 x) : ∃ S : Set ι, S.Finite ∧ ∀ y, EqOn y x S → y ∈ U := by
  rw [nhds_pi, Filter.mem_pi'] at hu
  obtain ⟨s, A, ha, hs⟩ := hu
  refine ⟨s, s.finite_toSet, fun y hy ↦ hs fun i hi ↦ ?_⟩
  rw [hy hi]
  exact mem_of_mem_nhds (ha i)

private theorem isOpenMap_proj : IsOpenMap (proj (Q := Q)) := by
  intro S hs
  obtain ⟨O, ho, rfl⟩ := isOpen_induced_iff.mp hs
  apply isOpen_iff_eventually.mpr
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨W, hw, B, hb, hO⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds (show x.val ∈ O from hx))
  obtain ⟨P, hp, Z, hz, hB⟩ := mem_nhds_prod_iff.mp hb
  obtain ⟨F, hf, hP⟩ := finite_support hp
  obtain ⟨D, hd, hZ⟩ := finite_support hz
  let E := F ∪ ⋃ d ∈ D, ⋃ e ∈ D, splitNodes d.1 e.1
  have he : E.Finite := hf.union (hd.biUnion fun d _ ↦ hd.biUnion fun e _ ↦
    (splitNodes_subsingleton d.1 e.1).finite)
  have hs : ∀ d ∈ D, ∀ e ∈ D, splitNodes d.1 e.1 ⊆ E :=
    fun d hd e he _ hn ↦ Or.inr (mem_biUnion hd (mem_biUnion he hn))
  have hgood : ∀ᶠ q in 𝓝 x.val.1, ∀ d ∈ D, ∀ n ∈ E, obeys (q, x.val.2) d n := by
    have ht : Tendsto (fun q ↦ (q, x.val.2)) (𝓝 x.val.1) (𝓝 x.val) :=
      (continuous_id.prodMk continuous_const).continuousAt
    exact (eventually_all_finite hd).mpr fun d _ ↦ (eventually_all_finite he).mpr fun n _ ↦
      (ht.eventually (stable x.val d n)).mono fun _ h ↦ h.mpr (x.property d n)
  change ∀ᶠ q in 𝓝 x.val.1, _
  filter_upwards [hw, hgood] with q hq h
  obtain ⟨p', z', hv, hp', hz'⟩ := extend_bits q _ _ E D hs h
  exact ⟨⟨(q, p', z'), hv⟩, hO ⟨hq, hB ⟨hP p' (hp'.mono subset_union_left), hZ z' hz'⟩⟩, rfl⟩

private theorem codeBit {A : Set Q} (ha : IsClopen A) {f : A → Bool} (hf : Continuous f) :
    ∃ c : Letter Q, ∀ a : A, f a = true ↔ a.val ∈ c.val := by
  let S := f ⁻¹' {true}
  have hc : IsClopen S := (isClopen_discrete _).preimage hf
  have hi : IsClopen (Subtype.val '' S) :=
    ⟨ha.isClosed.isClosedMap_subtypeVal _ hc.isClosed, ha.isOpen.isOpenMap_subtypeVal _ hc.isOpen⟩
  refine ⟨⟨_, hi⟩, fun a ↦ ⟨fun h ↦ ⟨a, h, rfl⟩, ?_⟩⟩
  rintro ⟨b, hb, he⟩
  exact (Subtype.ext he : b = a) ▸ hb

private theorem no_section [CompactSpace Q] [T2Space Q] [TotallyDisconnectedSpace Q]
    {A U V : Set Q} (ha : IsClopen A) (hu : IsOpen U) (hv : IsOpen V)
    (hua : U ⊆ A) (hva : V ⊆ A) (hd : Disjoint U V)
    (hsep : ∀ C : Set Q, IsClopen C → U ⊆ C → ¬ Disjoint C V) :
    ¬ ∃ s : A → points Q, Continuous s ∧ ∀ a, proj (s a) = a.val := by
  rintro ⟨s, hs, he⟩
  have hs' : Continuous fun a ↦ (s a).val := continuous_subtypeVal.comp hs
  choose c hc using fun n : Node Q ↦ codeBit ha ((continuous_apply n).comp hs'.snd.fst)
  obtain ⟨b, hb⟩ := diagonal c
  let d : Test Q := (b, ⟨(U, V), hd⟩)
  have forced (t : Bool) (ho : IsOpen (side d.2 t)) (a : A) (h : a.val ∈ side d.2 t) :
      (s a).val.2.2 d = t := by
    obtain ⟨W, hw, haW, hW⟩ := exists_isClopen_mem_of_isOpen ho h
    let j : Letter Q := ⟨W, hw⟩
    refine (s a).property d (prefixAt b j) rfl ?_ ?_ t hW
    · change proj (s a) ∈ W
      rwa [he a]
    · change (s a).val.2.1 (prefixAt b j) = true ↔ proj (s a) ∈ (b j).val
      rw [he a, hb j]
      exact hc _ a
  obtain ⟨C, hC⟩ := codeBit ha ((continuous_apply d).comp hs'.snd.snd)
  apply hsep C.val C.property
  · exact fun q hq ↦ (hC ⟨q, hua hq⟩).mp (forced true hu _ hq)
  · refine disjoint_left.mpr fun q hq hqv ↦ ?_
    have ht : (s ⟨q, hva hqv⟩).val.2.2 d = true := (hC ⟨q, hva hqv⟩).mpr hq
    exact Bool.false_ne_true ((forced false hv ⟨q, hva hqv⟩ hqv).symm.trans ht)

/-- If every nonempty clopen subspace contains two disjoint open sets with no clopen
separator, an open continuous surjection between compact totally disconnected Hausdorff
spaces can have no section on any nonempty clopen subset of the base. -/
public theorem exists_open_surjection (Q : Type) [TopologicalSpace Q] [CompactSpace Q]
    [T2Space Q] [TotallyDisconnectedSpace Q]
    (hgap : ∀ A : Set Q, IsClopen A → A.Nonempty →
      ∃ U V : Set Q, IsOpen U ∧ IsOpen V ∧ U ⊆ A ∧ V ⊆ A ∧ Disjoint U V ∧
        ∀ C : Set Q, IsClopen C → U ⊆ C → ¬ Disjoint C V) :
    ∃ (F : Type) (_ : TopologicalSpace F) (_ : CompactSpace F) (_ : T2Space F)
      (_ : TotallyDisconnectedSpace F) (π : F → Q), Continuous π ∧ IsOpenMap π ∧
        Function.Surjective π ∧ ∀ A : Set Q, IsClopen A → A.Nonempty →
          ¬ ∃ s : A → F, Continuous s ∧ ∀ a, π (s a) = a.val := by
  refine ⟨points Q, inferInstance, isCompact_iff_compactSpace.mp isClosed_points.isCompact,
    inferInstance, inferInstance, proj, continuous_fst.comp continuous_subtypeVal,
    isOpenMap_proj, surjective_proj, fun A ha hne ↦ ?_⟩
  obtain ⟨U, V, hu, hv, hua, hva, hd, hsep⟩ := hgap A ha hne
  exact no_section ha hu hv hua hva hd hsep

end TopologyByExample.WeakCover
