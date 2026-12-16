/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Spaces.SparseTwin057
public import TopologyByExample.Spaces.VanMill.Construction
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.ForcingBaseTwin092

/-!
# `TopologyByExample.Spaces.VanMill.Main`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.VanMill.General
section _Consolidated_001

/-!
# Van Mill's theorem for general Polish Boolean groups

The joining hypothesis of Remark 3.6 in van Mill's *A topological group having no
homeomorphisms other than translations* lets us bypass countable sets of forbidden
points. This suffices both to obtain connectedness and, under the local version,
to obtain local connectedness. The argument applies to each trace meeting all
uncountable closed sets, including those left after small deletions from the subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.VanMill

variable {G : Type} [TopologicalSpace G]

/-- Any two points in `V` can be joined inside `W` avoiding a prescribed countable
set of other points. -/
def JoinsAvoiding (V W : Set G) : Prop :=
  ∀ x ∈ V, ∀ y ∈ V, ∀ K : Set G, K.Countable → x ∉ K → y ∉ K →
    ∃ C : Set G, C ⊆ W ∧ x ∈ C ∧ y ∈ C ∧ IsPreconnected C ∧ Disjoint C K

/-- A family of continuum many connected sets joining the endpoints inside `W`,
pairwise disjoint outside the two endpoints. -/
def ManyJoins (V W : Set G) : Prop :=
  ∀ x ∈ V, ∀ y ∈ V, x ≠ y → ∃ C : ℝ → Set G,
    (∀ i, C i ⊆ W ∧ x ∈ C i ∧ y ∈ C i ∧ IsPreconnected (C i)) ∧
      ∀ i j, i ≠ j → C i ∩ C j ⊆ {x, y}

/-- Van Mill's family of subcontinua in Remark 3.6 supplies the avoidance hypothesis.
Compactness of the connecting sets is unnecessary. -/
theorem ManyJoins.avoiding {V W : Set G} (hm : ManyJoins V W) (hs : V ⊆ W) :
    JoinsAvoiding V W := by
  intro x hx y hy K hk hnx hny
  by_cases he : x = y
  · subst y
    exact ⟨{x}, singleton_subset_iff.mpr (hs hx), rfl, rfl, isPreconnected_singleton,
      disjoint_singleton_left.mpr hnx⟩
  obtain ⟨C, hc, hd⟩ := hm x hx y hy he
  suffices ∃ i, Disjoint (C i) K by
    obtain ⟨i, hi⟩ := this
    exact ⟨C i, (hc i).1, (hc i).2.1, (hc i).2.2.1, (hc i).2.2.2, hi⟩
  by_contra! hn
  choose f hf using fun i ↦ not_disjoint_iff.mp (hn i)
  have hi : Function.Injective f := by
    intro i j hij
    by_contra h
    rcases hd i j h ⟨(hf i).1, hij.symm ▸ (hf j).1⟩ with hix | hiy
    · exact hnx ((show f i = x from hix) ▸ (hf i).2)
    · exact hny ((show f i = y from hiy) ▸ (hf i).2)
  have hle : #ℝ ≤ #K := mk_le_of_injective (f := fun i ↦ (⟨f i, (hf i).2⟩ : K))
    fun i j h ↦ hi (congrArg Subtype.val h)
  rw [mk_real] at hle
  exact aleph0_lt_continuum.not_ge (hle.trans (le_aleph0_iff_set_countable.mpr hk))

/-- Each neighbourhood contains a smaller open neighbourhood in which endpoints
can be joined in the original neighbourhood while bypassing countably many points. -/
def LocalJoinsAvoiding (G : Type) [TopologicalSpace G] : Prop :=
  ∀ W : Set G, IsOpen W → ∀ x ∈ W, ∃ V : Set G,
    IsOpen V ∧ x ∈ V ∧ V ⊆ W ∧ JoinsAvoiding V W

/-- The ambient space is locally connected under the local condition. -/
theorem LocalJoinsAvoiding.locallyConnected (h : LocalJoinsAvoiding G) :
    LocallyConnectedSpace G := by
  apply locallyConnectedSpace_iff_connectedComponentIn_open.mpr
  intro W hw x _
  rw [isOpen_iff_mem_nhds]
  intro y hy
  rw [connectedComponentIn_eq hy]
  obtain ⟨V, hv, hyv, -, hj⟩ := h W hw y (connectedComponentIn_subset W x hy)
  refine Filter.mem_of_superset (hv.mem_nhds hyv) fun z hz ↦ ?_
  obtain ⟨C, hs, hyc, hzc, hc, -⟩ :=
    hj y hyv z hz ∅ countable_empty (notMem_empty y) (notMem_empty z)
  exact hc.subset_connectedComponentIn hyc hs hzc

variable [PolishSpace G] [Nontrivial G] [ConnectedSpace G]

/-- In a separation of the trace, no endpoints on opposite sides can be joined
around the countable set missed by the two ambient open sets. -/
private theorem sides {S W a b : Set G} (hit : Hits S) (hw : IsOpen W)
    (ha : IsOpen a) (hb : IsOpen b) (hcov : W ∩ S ⊆ a ∪ b)
    (hn : ¬(W ∩ S ∩ (a ∩ b)).Nonempty) {V : Set G}
    (hj : JoinsAvoiding V W) : V ⊆ aᶜ ∨ V ⊆ bᶜ := by
  by_contra! h
  obtain ⟨x, hx, hxa⟩ := not_subset.mp h.1
  obtain ⟨y, hy, hyb⟩ := not_subset.mp h.2
  have hax : x ∈ a := not_not.mp hxa
  have hby : y ∈ b := not_not.mp hyb
  obtain ⟨C, hcw, hxc, hyc, hc, hd⟩ := hj x hx y hy _ (hit.small hw (ha.union hb) hcov)
    (fun he ↦ he.2 (Or.inl hax)) (fun he ↦ he.2 (Or.inr hby))
  have hsub : C ⊆ a ∪ b := by
    intro z hz
    by_contra he
    exact disjoint_left.mp hd hz ⟨hcw hz, he⟩
  obtain ⟨z, hz, hab⟩ := hc a b ha hb hsub ⟨x, hxc, hax⟩ ⟨y, hyc, hby⟩
  obtain ⟨t, ⟨ht, ht'⟩, hts⟩ := hit.dense.inter_open_nonempty _
    (hw.inter (ha.inter hb)) ⟨z, hcw hz, hab⟩
  exact hn ⟨t, ⟨ht, hts⟩, ht'⟩

/-- Global avoidance makes every trace meeting all uncountable closed sets connected. -/
theorem Hits.preconnected_of_avoiding {S : Set G} (hit : Hits S)
    (h : JoinsAvoiding Set.univ (Set.univ : Set G)) : IsPreconnected S := by
  intro a b ha hb hcov hna hnb
  by_contra hn
  rw [← univ_inter S] at hcov hn
  rcases sides hit isOpen_univ ha hb hcov hn h with he | he
  · obtain ⟨x, -, hx⟩ := hna
    exact he (mem_univ x) hx
  · obtain ⟨y, -, hy⟩ := hnb
    exact he (mem_univ y) hy

/-- Under local avoidance every connected open set has a connected trace. -/
theorem Hits.preconnected_inter_of_avoiding {S W : Set G} (hit : Hits S)
    (h : LocalJoinsAvoiding G) (hw : IsOpen W) (hc : IsPreconnected W) :
    IsPreconnected (W ∩ S) := by
  intro a b ha hb hcov hna hnb
  by_contra hn
  have cover : W ⊆ interior aᶜ ∪ interior bᶜ := by
    intro z hz
    obtain ⟨V, hv, hzv, -, hj⟩ := h W hw z hz
    rcases sides hit hw ha hb hcov hn hj with he | he
    · exact Or.inl (interior_maximal he hv hzv)
    · exact Or.inr (interior_maximal he hv hzv)
  obtain ⟨x, ⟨hx, -⟩, hxa⟩ := hna
  obtain ⟨y, ⟨hy, -⟩, hyb⟩ := hnb
  have hx' := (cover hx).resolve_left fun ht ↦ interior_subset ht hxa
  have hy' := (cover hy).resolve_right fun ht ↦ interior_subset ht hyb
  obtain ⟨z, hz, hz'⟩ := hc _ _ isOpen_interior isOpen_interior cover ⟨y, hy, hy'⟩ ⟨x, hx, hx'⟩
  obtain ⟨t, ⟨ht, hta, htb⟩, hts⟩ := hit.dense.inter_open_nonempty _
    (hw.inter (isOpen_interior.inter isOpen_interior)) ⟨z, hz, hz'⟩
  exact (hcov ⟨ht, hts⟩).elim (interior_subset hta) (interior_subset htb)

/-- Local connectedness of the trace follows by restricting connected open neighbourhoods. -/
theorem Hits.local_of_avoiding {S : Set G} (hit : Hits S) (h : LocalJoinsAvoiding G) :
    LocallyConnectedSpace S := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro x W hw
  obtain ⟨A, ha, hao, hx⟩ := mem_nhds_iff.mp hw
  obtain ⟨B, hb, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp hao
  obtain ⟨U, hu, ho, hxu, hcu⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h.locallyConnected
      x.val B (hb.mem_nhds hx)
  have hym : x ∈ Subtype.val ⁻¹' U := hxu
  refine ⟨_, (preimage_mono hu).trans ha, ho.preimage continuous_subtypeVal,
    hym, ⟨x, hym⟩, IsInducing.subtypeVal.isPreconnected_image.mp ?_⟩
  rw [image_preimage_eq_inter_range, Subtype.range_val]
  exact hit.preconnected_inter_of_avoiding h ho hcu.2

omit [ConnectedSpace G] [PolishSpace G] in
/-- Global avoidance in particular implies ambient connectedness. -/
theorem JoinsAvoiding.connectedSpace
    (h : JoinsAvoiding Set.univ (Set.univ : Set G)) : ConnectedSpace G := by
  refine { toNonempty := inferInstance, isPreconnected_univ := isPreconnected_of_forall_pair ?_ }
  intro x hx y hy
  obtain ⟨C, hs, hxc, hyc, hc, -⟩ :=
    h x hx y hy ∅ countable_empty (notMem_empty x) (notMem_empty y)
  exact ⟨C, hs, hxc, hyc, hc⟩

omit [ConnectedSpace G]

variable [AddCommGroup G] [IsTopologicalAddGroup G]

/-- Van Mill's Theorem 3.1 with the countable avoidance criterion. The same subgroup
has the extension property of §3.3, and all its one-point deletions are rigid. -/
theorem exists_translation_subgroup (hG : ∀ x : G, x + x = 0)
    (h : JoinsAvoiding Set.univ (Set.univ : Set G)) :
    ∃ H : AddSubgroup G, H ≠ ⊤ ∧ Dense (H : Set G) ∧ ConnectedSpace H ∧
      (LocalJoinsAvoiding G → LocallyConnectedSpace H) ∧
      (∀ e : H ≃ₜ H, ∃ a : H, ∀ x, e x = x + a) ∧
      (∀ p : H, RigidSpace ({p}ᶜ : Set H)) ∧
      ∀ A : Set H, A.Countable → ∀ f : H → H, ContinuousOn f Aᶜ →
        (∀ y, {x | x ∈ Aᶜ ∧ f x = y}.Countable) → ∃ a : H, ∀ x ∈ Aᶜ, f x = x + a := by
  have := h.connectedSpace
  have hcard : #G = 𝔠 := by
    refine le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0 ?_
    simpa using large_open (isOpen_univ (X := G)) univ_nonempty
  obtain ⟨H, hproper, hhit, hdiag⟩ := coded hG hcard
  have ht {A : Set H} (ha : #A < 𝔠) : Hits (Subtype.val '' Aᶜ : Set G) := by
    intro K hk hn
    by_contra he
    have hs : K ∩ (H : Set G) ⊆ Subtype.val '' A := by
      intro x hx
      refine ⟨⟨x, hx.2⟩, ?_, rfl⟩
      by_contra hA
      exact he ⟨x, hx.1, ⟨x, hx.2⟩, hA, rfl⟩
    exact ha.not_ge ((hhit K hk hn).ge.trans ((mk_le_mk_of_subset hs).trans mk_image_le))
  have hit : Hits (H : Set G) := by
    have ht' := ht (A := ∅) (mk_le_aleph0.trans_lt aleph0_lt_continuum)
    rw [compl_empty, image_univ, Subtype.range_val] at ht'
    exact ht'
  have hd {A : Set H} (ha : #A < 𝔠) : Dense Aᶜ ∧ IsPreconnected Aᶜ :=
    ⟨IsInducing.subtypeVal.dense_iff.mpr fun x ↦ (ht ha).dense x.val,
      IsInducing.subtypeVal.isPreconnected_image.mp ((ht ha).preconnected_of_avoiding h)⟩
  have hconn : ConnectedSpace H := by
    have hc := (hd (A := ∅) (mk_le_aleph0.trans_lt aleph0_lt_continuum)).2
    rw [compl_empty] at hc
    exact { toNonempty := inferInstance, isPreconnected_univ := hc }
  have hbool : ∀ x : H, x + x = 0 := fun x ↦ Subtype.ext (hG x)
  have : MetrizableSpace H := IsEmbedding.subtypeVal.metrizableSpace
  have he (A : Set H) (ha : A.Countable) (f : H → H) (hf : ContinuousOn f Aᶜ)
      (hc : ∀ y, {x | x ∈ Aᶜ ∧ f x = y}.Countable) : ∃ a : H, ∀ x ∈ Aᶜ, f x = x + a :=
    extend_of_small hbool hd A ha f hf hc (hdiag A ha f hf)
  have hi (A : Set H) (ha : A.Countable) (f : H → H) (hf : ContinuousOn f Aᶜ)
      (hinj : InjOn f Aᶜ) : ∃ a : H, ∀ x ∈ Aᶜ, f x = x + a :=
    he A ha f hf fun _ ↦ Set.Subsingleton.countable
      fun _ hx _ hy ↦ hinj hx.1 hy.1 (hx.2.trans hy.2.symm)
  refine ⟨H, hproper, hit.dense, hconn, hit.local_of_avoiding, ?_,
    VanMillProfile.punctured_rigid hi, he⟩
  intro e
  obtain ⟨a, ha⟩ := hi ∅ countable_empty e e.continuous.continuousOn e.injective.injOn
  exact ⟨a, fun x ↦ ha x (by simp)⟩

/-- Van Mill's Theorem 3.1 in the form of Remark 3.6, using a continuum of joining
sets disjoint apart from their endpoints in place of a disc. -/
theorem exists_translation_subgroup_of_manyJoins (hG : ∀ x : G, x + x = 0)
    (h : ManyJoins Set.univ (Set.univ : Set G)) :
    ∃ H : AddSubgroup G, Dense (H : Set G) ∧ ConnectedSpace H ∧
      (∀ e : H ≃ₜ H, ∃ a : H, ∀ x, e x = x + a) ∧
      ((∀ W : Set G, IsOpen W → ∀ x ∈ W, ∃ V : Set G,
        IsOpen V ∧ x ∈ V ∧ V ⊆ W ∧ ManyJoins V W) → LocallyConnectedSpace H) := by
  obtain ⟨H, -, hd, hc, hl, he, -⟩ := exists_translation_subgroup hG (h.avoiding subset_rfl)
  refine ⟨H, hd, hc, he, fun hf ↦ hl ?_⟩
  intro W hw x hx
  obtain ⟨V, hv, hxv, hs, hm⟩ := hf W hw x hx
  exact ⟨V, hv, hxv, hs, hm.avoiding hs⟩

end TopologyByExample.VanMill

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.VanMill.CH
section _Consolidated_002

/-!
# Van Mill's constant-or-translation dichotomy

The topological step in van Mill's Theorem 4.1 only needs a countable set of candidate
values and displacements. Take ambient closures of the corresponding pieces. Away
from a countable exceptional set these closed sets are disjoint and cover. Along any
path avoiding the exceptional set, Sierpiński's theorem forces a single choice. One
dense path connected subset suffices to determine the map everywhere on its domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Function

namespace TopologyByExample.VanMill

variable {G : Type} [TopologicalSpace G] {ι : Type} [Countable ι]

/-- A countable closed cover with countably many exceptions and overlaps contains
the whole space as one of its members if every cocountable set contains a dense
path connected subset. -/
theorem exists_univ_of_countable_overlaps
    (hpath : ∀ K : Set G, K.Countable → ∃ D : Set G, Dense D ∧ IsPathConnected D ∧ Disjoint D K)
    (F : ι → Set G) (hF : ∀ i, IsClosed (F i)) (hmiss : (⋃ i, F i)ᶜ.Countable)
    (hover : ∀ i j, i ≠ j → (F i ∩ F j).Countable) : ∃ i, F i = univ := by
  let K := (⋃ i, F i)ᶜ ∪ ⋃ i, ⋃ j, ⋃ (_ : i ≠ j), F i ∩ F j
  have hk : K.Countable := hmiss.union (countable_iUnion fun i ↦ countable_iUnion fun j ↦
    countable_iUnion fun h ↦ hover i j h)
  obtain ⟨D, hd, ⟨x, hx, hxD⟩, hdK⟩ := hpath K hk
  have hcov : D ⊆ ⋃ i, F i := fun y hy ↦ by
    by_contra hn
    exact disjoint_left.mp hdK hy (Or.inl hn)
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  refine ⟨i, eq_univ_of_forall fun y ↦ closure_minimal ?_ (hF i) (hd y)⟩
  intro z hz
  obtain ⟨γ, hγ⟩ := hxD hz
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov hz)
  have hpair : Pairwise (Disjoint on fun k ↦ γ ⁻¹' F k) := by
    intro a b hab
    apply disjoint_left.mpr
    intro t ha hb
    exact disjoint_left.mp hdK (hγ t) (Or.inr (mem_iUnion.mpr ⟨a, mem_iUnion.mpr
      ⟨b, mem_iUnion.mpr ⟨hab, ha, hb⟩⟩⟩))
  have hfull : ⋃ k, γ ⁻¹' F k = univ := by
    rw [← preimage_iUnion]
    exact eq_univ_of_forall fun t ↦ hcov (hγ t)
  have he : i = j := PreconnectedSpace.subsingleton_setOf_nonempty_of_iUnion_eq_univ
    (F := fun k ↦ γ ⁻¹' F k) (fun k ↦ (hF k).preimage γ.continuous) hpair hfull
    ⟨0, by simpa using hi⟩ ⟨1, by simpa using hj⟩
  exact he.symm ▸ hj

variable [PolishSpace G] [AddCommGroup G] [IsTopologicalAddGroup G]
  (H : AddSubgroup G)
  (hhit : ∀ K : Set G, IsGδ K → ¬K.Countable → (K ∩ (H : Set G)).Nonempty)
  (hpath : ∀ K : Set G, K.Countable → ∃ D : Set G, Dense D ∧ IsPathConnected D ∧ Disjoint D K)

include hhit hpath

omit [IsTopologicalAddGroup G] in
/-- A continuous selection from a countable family of maps with countable pairwise
coincidence sets agrees with a single member, even after countably many deletions. -/
theorem single_selection (A : Set H) (hA : A.Countable) (f : H → H) (hf : ContinuousOn f Aᶜ)
    (p : ι → H → H) (hp : ∀ i, Continuous (p i))
    (he : ∀ i j, i ≠ j → {x | p i x = p j x}.Countable)
    (hc : ∀ x ∈ Aᶜ, ∃ i, f x = p i x) : ∃ i, ∀ x ∈ Aᶜ, f x = p i x := by
  let v : H → G := Subtype.val
  let E (i : ι) := {x ∈ Aᶜ | f x = p i x}
  let F (i : ι) := closure (v '' E i)
  have hd (i : ι) {x : H} (hx : x ∈ Aᶜ) (hi : v x ∈ F i) : f x = p i x := by
    have hx' : x ∈ closure (E i) := by
      rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
      exact hi
    have heq : EqOn f (p i) (E i) := fun _ h ↦ h.2
    exact heq.of_subset_closure (t := closure (E i) ∩ Aᶜ) (hf.mono inter_subset_right)
      (hp i).continuousOn (fun _ h ↦ ⟨subset_closure h, h.1⟩) inter_subset_left ⟨hx', hx⟩
  have hsmall (K : Set G) (hK : IsGδ K) (B : Set H) (hb : B.Countable)
      (hsub : ∀ x : H, v x ∈ K → x ∈ B) : K.Countable := by
    refine Countable.of_sdiff (t := v '' B) ?_ (hb.image _)
    by_contra hu
    obtain ⟨x, ⟨hx, hn⟩, hxH⟩ := hhit _ (hK.inter (hb.image v).isGδ_compl) hu
    exact hn ⟨⟨x, hxH⟩, hsub _ hx, rfl⟩
  have hmiss : (⋃ i, F i)ᶜ.Countable := by
    refine hsmall _ ?_ A hA ?_
    · rw [compl_iUnion]
      exact IsGδ.iInter_of_isOpen fun i ↦ isClosed_closure.isOpen_compl
    · intro x hx
      by_contra hn
      obtain ⟨i, hi⟩ := hc x hn
      exact hx (mem_iUnion.mpr ⟨i, subset_closure ⟨x, ⟨hn, hi⟩, rfl⟩⟩)
  have hover (i j : ι) (hij : i ≠ j) : (F i ∩ F j).Countable := by
    refine hsmall _ (isClosed_closure.inter isClosed_closure).isGδ _ (hA.union (he i j hij)) ?_
    intro x hx
    by_cases ha : x ∈ A
    · exact Or.inl ha
    · exact Or.inr ((hd i ha hx.1).symm.trans (hd j ha hx.2))
  obtain ⟨i, hi⟩ := exists_univ_of_countable_overlaps hpath F
    (fun _ ↦ isClosed_closure) hmiss hover
  exact ⟨i, fun x hx ↦ hd i hx (hi.symm ▸ mem_univ (v x))⟩

/-- The topological step in van Mill's Theorem 4.1. Under CH every set of cardinality
less than the continuum is countable, so the diagonal construction supplies such an
`S` for each continuous self-map. -/
theorem constant_or_translation (bool : ∀ x : H, x + x = 0)
    (A : Set H) (hA : A.Countable) (f : H → H) (hf : ContinuousOn f Aᶜ)
    (S : Set H) (hS : S.Countable) (hc : ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S) :
    (∃ a : H, ∀ x ∈ Aᶜ, f x = a) ∨ ∃ a : H, ∀ x ∈ Aᶜ, f x = x + a := by
  have : Countable S := hS.to_subtype
  let p : S ⊕ S → H → H := Sum.elim (fun s _ ↦ s.val) (fun s x ↦ x + s.val)
  have hp : ∀ i, Continuous (p i) := by
    rintro (s | s)
    · exact continuous_const
    · exact continuous_id.add continuous_const
  have he : ∀ i j, i ≠ j → {x | p i x = p j x}.Countable := by
    rintro (s | s) (t | t) hn <;> apply Set.Subsingleton.countable <;> intro x hx y hy
    · exact (hn (congrArg Sum.inl (Subtype.ext hx))).elim
    · exact add_right_cancel (show x + t.val = y + t.val from Eq.trans (Eq.symm hx) hy)
    · exact add_right_cancel (show x + s.val = y + s.val from Eq.trans hx (Eq.symm hy))
    · exact (hn (congrArg Sum.inr (Subtype.ext (add_left_cancel hx)))).elim
  have hcov : ∀ x ∈ Aᶜ, ∃ i, f x = p i x := by
    intro x hx
    rcases hc x hx with hs | hs
    · exact ⟨Sum.inl ⟨_, hs⟩, rfl⟩
    · refine ⟨Sum.inr ⟨_, hs⟩, ?_⟩
      change f x = x + (f x + x)
      rw [add_comm (f x), ← add_assoc, bool, zero_add]
  obtain ⟨s | s, hs⟩ := single_selection H hhit hpath A hA f hf p hp he hcov
  · exact Or.inl ⟨s.val, hs⟩
  · exact Or.inr ⟨s.val, hs⟩

/-- Van Mill's Theorem 4.1 for a subgroup with the diagonal property, allowing
a countable exceptional set in the domain. -/
theorem constant_or_translation_of_ch (bool : ∀ x : H, x + x = 0)
    (hdiag : ∀ A : Set H, A.Countable → ∀ f : H → H, ContinuousOn f Aᶜ →
      ∃ S : Set H, Cardinal.mk S < Cardinal.continuum ∧ ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S)
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (A : Set H) (hA : A.Countable) (f : H → H) (hf : ContinuousOn f Aᶜ) :
    (∃ a : H, ∀ x ∈ Aᶜ, f x = a) ∨ ∃ a : H, ∀ x ∈ Aᶜ, f x = x + a := by
  obtain ⟨S, hs, hc⟩ := hdiag A hA f hf
  rw [hCH, Cardinal.lt_aleph_one_iff, Cardinal.le_aleph0_iff_set_countable] at hs
  exact constant_or_translation H hhit hpath bool A hA f hf S hs hc

end TopologyByExample.VanMill

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.VanMill.Main
section _Consolidated_003

/-!
# Van Mill's translation group and its rigid puncture

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

open VanMillProfile

/-- The two defining properties of the chosen proper subgroup. -/
theorem construction : subgroup ≠ ⊤ ∧
    (∀ K : Set Plane, IsClosed K → ¬ K.Countable → #↥(K ∩ (subgroup : Set Plane)) = 𝔠) ∧
    ∀ A : Set Carrier, A.Countable → ∀ f : Carrier → Carrier, ContinuousOn f Aᶜ →
      ∃ S : Set Carrier, #S < 𝔠 ∧ ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S :=
  (coded twice size_plane).choose_spec

/-- The injective special case of the extension theorem. -/
theorem extend_injection (A : Set Carrier) (ha : A.Countable) (f : Carrier → Carrier)
    (hf : ContinuousOn f Aᶜ) (hi : InjOn f Aᶜ) :
    ∃ a : Carrier, ∀ x ∈ Aᶜ, f x = x + a :=
  extend A ha f hf fun _ ↦ Set.Subsingleton.countable
    fun _ hx _ hy ↦ hi hx.1 hy.1 (hx.2.trans hy.2.symm)

/-- Van Mill's Theorem 3.1 for the constructed group. -/
theorem translations (e : Carrier ≃ₜ Carrier) : ∃ a : Carrier, ∀ x, e x = x + a := by
  obtain ⟨a, ha⟩ := extend_injection ∅ countable_empty e e.continuous.continuousOn
    e.injective.injOn
  exact ⟨a, fun x ↦ ha x (by simp)⟩

/-- Under CH the countability assumption on fibres can be dropped at the
cost of allowing constant maps (van Mill's Theorem 4.1). -/
theorem dichotomy (ch : continuum.{0} = aleph 1) (A : Set Carrier) (ha : A.Countable)
    (f : Carrier → Carrier) (hf : ContinuousOn f Aᶜ) :
    (∃ a, ∀ x ∈ Aᶜ, f x = a) ∨ ∃ a, ∀ x ∈ Aᶜ, f x = x + a :=
  constant_or_translation_of_ch subgroup (fun _ ↦ meets_gdelta_of_meets_closed hits)
    dense_grid boolean (coded twice size_plane).choose_spec.2.2 ch A ha f hf

/-- Topological automorphisms are trivial. -/
theorem automorphism (e : Carrier ≃ₜ+ Carrier) : ∀ x, e x = x :=
  automorphism_eq_id translations e

/-- The compact-open group is isomorphic to the original group. -/
def evaluation :
    let : TopologicalSpace (Carrier ≃ₜ Carrier) := compactOpenHomeoTopology Carrier
    (Carrier ≃ₜ Carrier) ≃ₜ* Multiplicative Carrier :=
  evalZeroIso translations

/-- The topological group of homeomorphisms recovers the space. -/
theorem evaluation_iso :
    let : TopologicalSpace (Carrier ≃ₜ Carrier) := compactOpenHomeoTopology Carrier
    Nonempty ((Carrier ≃ₜ Carrier) ≃ₜ* Multiplicative Carrier) := ⟨evaluation⟩

/-- The self-map case of Theorem 4.1. -/
theorem self_maps (ch : continuum.{0} = aleph 1) (f : Carrier → Carrier) (hf : Continuous f) :
    (∃ a, ∀ x, f x = a) ∨ ∃ a, ∀ x, f x = x + a := by
  simpa using dichotomy ch ∅ countable_empty f hf.continuousOn

/-- Every compact subset is countable. -/
theorem small_compact : ∀ K : Set Carrier, IsCompact K → K.Countable :=
  compact_countable subgroup
    (fun he ↦ (coded twice size_plane).choose_spec.1 (SetLike.coe_injective he)) hits

instance : SecondCountableTopology Carrier :=
  IsEmbedding.subtypeVal.secondCountableTopology
instance : PunctiformSpace Carrier := punctiform small_compact
instance : AdmitsTopologicalGroupStructure Carrier := admitsTopologicalGroupStructure
instance : UniquelyHomogeneousSpace Carrier := uniquelyHomogeneous translations
instance : CompactOpenHomeoGroup Carrier := compactOpenHomeoGroup translations
instance : TorsionHomeomorphismGroup Carrier := torsion boolean translations
instance : AbelianHomeomorphismGroup Carrier := abelian translations
instance : BihomogeneousSpace Carrier := bihomogeneous boolean

/-- This transitive group of involutions is uncountable. -/
theorem uncountable_group : ¬CountableHomeomorphismGroup Carrier :=
  not_countableHomeomorphismGroup

/-- The group has size continuum. -/
theorem cardinality : #(Carrier ≃ₜ Carrier) = 𝔠 := by
  obtain ⟨x, y, hn⟩ := exists_pair_ne Carrier
  let : TopologicalSpace (Carrier ≃ₜ Carrier) := compactOpenHomeoTopology Carrier
  rw [mk_congr (evalZeroHomeomorph translations).toEquiv]
  refine le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0 ?_
  simpa using large_connected isPreconnected_univ (mem_univ x) (mem_univ y) hn

/-- A dense connected complement cannot be totally disconnected. -/
private theorem no_dispersion {Y : Type} [TopologicalSpace Y] [T1Space Y] [Nontrivial Y]
    (h : ∀ A : Set Y, A.Countable → Dense Aᶜ ∧ IsPreconnected Aᶜ) :
    ¬HasCountableDispersionSet Y := by
  rintro ⟨A, ha, hd⟩
  obtain ⟨dens, conn⟩ := h A ha
  have hs := hd _ Subset.rfl conn
  have hu := hs.isClosed.closure_eq.symm.trans dens.closure_eq
  rw [hu] at hs
  exact not_subsingleton Y ⟨fun x y ↦ hs (mem_univ x) (mem_univ y)⟩

/-- No countable deletion disperses the group. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Carrier :=
  no_dispersion fun _ ha ↦ deletion
    ((le_aleph0_iff_set_countable.mpr ha).trans_lt aleph0_lt_continuum)

/-- Theorem 6.1 holds at every point. -/
theorem rigid_compl (p : Carrier) : RigidSpace ({p}ᶜ : Set Carrier) :=
  punctured_rigid extend_injection p

/-- The rigid space obtained by removing the identity. -/
abbrev Punctured := ↥({0}ᶜ : Set Carrier)

namespace Punctured

instance : RigidSpace Punctured := rigid_compl 0

instance : ConnectedSpace Punctured :=
  isConnected_iff_connectedSpace.mp
    (let h := deletion (A := {0}) (mk_le_aleph0.trans_lt aleph0_lt_continuum)
     ⟨h.1.nonempty, h.2⟩)

instance : LocallyConnectedSpace Punctured := isOpen_compl_singleton.locallyConnectedSpace
instance : BaireSpace Punctured := baireSpace_open_of_meets_closed hits isOpen_compl_singleton
instance : PunctiformSpace Punctured := punctiform fun _ hk ↦
  countable_of_injective_of_countable_image Subtype.val_injective.injOn
    (small_compact _ (hk.image continuous_subtypeVal))

instance : Nontrivial Punctured := by
  obtain ⟨x, hx⟩ := (deletion (A := {0}) (mk_le_aleph0.trans_lt aleph0_lt_continuum)).1.nonempty
  obtain ⟨y, hy⟩ := (deletion (A := {0, x}) (mk_le_aleph0.trans_lt aleph0_lt_continuum)).1.nonempty
  exact ⟨⟨x, hx⟩, ⟨y, fun h ↦ hy (Or.inl h)⟩, fun e ↦ hy
    (Or.inr (congrArg Subtype.val e.symm))⟩

/-- The puncture also withstands any countable deletion. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Punctured := by
  apply no_dispersion
  intro A ha
  have he : Subtype.val '' Aᶜ = (insert 0 (Subtype.val '' A) : Set Carrier)ᶜ := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩ (hz | ⟨z, hz, he⟩)
      · exact y.property hz
      · exact hy (Subtype.val_injective he ▸ hz)
    · intro hx
      exact ⟨⟨x, fun he ↦ hx (Or.inl he)⟩, fun h ↦ hx (Or.inr ⟨_, h, rfl⟩), rfl⟩
  obtain ⟨hd, hc⟩ := deletion ((le_aleph0_iff_set_countable.mpr
    ((ha.image Subtype.val).insert 0)).trans_lt aleph0_lt_continuum)
  rw [← he] at hd hc
  exact ⟨IsInducing.subtypeVal.dense_iff.mpr fun x ↦ hd x.val,
    IsInducing.subtypeVal.isPreconnected_image.mp hc⟩

/-- Under CH a continuous self-map of the puncture is constant or the identity. -/
theorem constant_or_id (ch : continuum.{0} = aleph 1)
    (f : Punctured → Punctured) (hf : Continuous f) :
    (∀ x y, f x = f y) ∨ f = id :=
  punctured_constant_or_id (dichotomy ch) 0 f hf

end Punctured
end TopologyByExample.VanMill

end
end _Consolidated_003
