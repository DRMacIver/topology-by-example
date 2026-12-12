/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VanMill.Construction
public import TopologyByExample.Spaces.VanMill.Profile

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
