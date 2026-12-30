/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.Separation.Regular

/-!
# Suitable sets lift through quotients by compact normal subgroups

Let `q : G → Q` be a quotient homomorphism of Hausdorff topological groups, where `G` is countably
compact and the kernel of `q` is compact. If `Q` has a suitable set, then so does `G`.

A suitable set is obtained from a family which is null (each neighbourhood of the identity contains
all but finitely many terms) and generates a dense subgroup. Such families are built modulo closed
normal subgroups `L` of the kernel, and Zorn's lemma is applied to the pairs of a subgroup and a
family. Compactness of the kernel gives upper bounds for chains. If `L` is not trivial, countable
compactness of `G` gives a smaller closed normal subgroup cut out by a sequence of identity
neighbourhoods. The old family lifts, choosing each lift as deep in that sequence as possible, and
a null family which generates `L` modulo the smaller subgroup is added.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology
open scoped Pointwise
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.RecentProgress3Part1

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3972

private theorem mem_closure_of_mapClusterPt {X : Type*} [TopologicalSpace X] {x : ℕ → X} {p : X}
    {A : Set X} (h : MapClusterPt p atTop x) (hA : ∀ᶠ n in atTop, x n ∈ A) : p ∈ closure A := by
  rw [mem_closure_iff_nhds]
  intro t ht
  obtain ⟨n, hn, hn'⟩ := ((mapClusterPt_iff_frequently.1 h t ht).and_eventually hA).exists
  exact ⟨x n, hn, hn'⟩

private theorem exists_clusterPt_seq {X : Type*} [TopologicalSpace X] [CountablyCompactSpace X]
    (x : ℕ → X) : ∃ a, MapClusterPt a atTop x := by
  obtain ⟨a, -, ha⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt x
    (Eventually.of_forall fun _ ↦ mem_univ _)
  exact ⟨a, ha⟩

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

section CountablyCompact

variable [CountablyCompactSpace G]

private theorem exists_finset_cover {V : Set G} (hV : V ∈ 𝓝 (1 : G)) :
    ∃ F : Finset G, ∀ g : G, ∃ f ∈ F, g * f⁻¹ ∈ V := by
  classical
  by_contra! h
  choose next hnext using h
  let F : ℕ → Finset G := fun n ↦ Nat.rec ∅ (fun _ s ↦ insert (next s) s) n
  have hF : Monotone F := monotone_nat_of_le_succ fun n ↦ Finset.subset_insert _ _
  obtain ⟨W, hW, -, hWinv, hWmul⟩ := exists_closed_nhds_one_inv_eq_mul_subset hV
  obtain ⟨a, ha⟩ := exists_clusterPt_seq fun n ↦ next (F n)
  have hnhds : (fun z : G ↦ z * a⁻¹) ⁻¹' W ∈ 𝓝 a := by
    apply (continuous_mul_const a⁻¹).continuousAt.preimage_mem_nhds
    simpa using hW
  have hfreq := mapClusterPt_iff_frequently.1 ha _ hnhds
  obtain ⟨m, hm⟩ := hfreq.exists
  obtain ⟨n, hmn, hn⟩ := (frequently_atTop.1 hfreq) (m + 1)
  have hmem : next (F m) ∈ F n :=
    hF (Nat.succ_le_of_lt hmn) (Finset.mem_insert_self _ _)
  refine hnext (F n) _ hmem (hWmul ?_)
  have hm' : (next (F m) * a⁻¹)⁻¹ ∈ W := (Set.ext_iff.1 hWinv _).1 (Set.inv_mem_inv.2 hm)
  have hn' : next (F n) * a⁻¹ ∈ W := hn
  have := Set.mul_mem_mul hn' hm'
  simpa [mul_assoc] using this

private theorem exists_conj_nhds {V : Set G} (hV : V ∈ 𝓝 (1 : G)) :
    ∃ W ∈ 𝓝 (1 : G), ∀ g : G, ∀ w ∈ W, g * w * g⁻¹ ∈ V := by
  obtain ⟨V₁, hV₁, -, -, hV₁mul⟩ := exists_closed_nhds_one_inv_eq_mul_subset hV
  obtain ⟨V₀, hV₀, -, hV₀inv, hV₀mul⟩ := exists_closed_nhds_one_inv_eq_mul_subset hV₁
  obtain ⟨F, hF⟩ := exists_finset_cover hV₀
  refine ⟨⋂ f ∈ F, (fun w ↦ f * w * f⁻¹) ⁻¹' V₀, ?_, fun g w hw ↦ ?_⟩
  · refine (biInter_finset_mem F).2 fun f _ ↦ ?_
    have hc : Continuous fun w : G ↦ f * w * f⁻¹ := by fun_prop
    apply hc.continuousAt.preimage_mem_nhds
    simpa using hV₀
  · obtain ⟨f, hfF, hf⟩ := hF g
    have hfw : f * w * f⁻¹ ∈ V₀ := mem_iInter₂.1 hw f hfF
    have hinv : (g * f⁻¹)⁻¹ ∈ V₀ := by
      rw [← hV₀inv]
      exact Set.inv_mem_inv.2 hf
    have h1 : g * f⁻¹ * (f * w * f⁻¹) ∈ V₁ := hV₀mul (Set.mul_mem_mul hf hfw)
    have h2 : (g * f⁻¹)⁻¹ ∈ V₁ :=
      hV₀mul (by simpa using Set.mul_mem_mul (mem_of_mem_nhds hV₀) hinv)
    have := hV₁mul (Set.mul_mem_mul h1 h2)
    simpa [mul_assoc] using this

private theorem exists_next {V : Set G} (hV : V ∈ 𝓝 (1 : G)) :
    ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧ W⁻¹ = W ∧ W * W ⊆ V ∧
      ∀ g : G, ∀ w ∈ W, g * w * g⁻¹ ∈ V := by
  obtain ⟨A, hA, -, -, hAmul⟩ := exists_closed_nhds_one_inv_eq_mul_subset hV
  obtain ⟨B, hB, hBconj⟩ := exists_conj_nhds hV
  obtain ⟨C, hCsub, hC, h1⟩ := mem_nhds_iff.1 (inter_mem hA hB)
  refine ⟨C ∩ C⁻¹, hC.inter hC.inv, ⟨h1, by simpa using h1⟩, by simp [inter_comm], ?_,
    fun g w hw ↦ hBconj g w (hCsub hw.1).2⟩
  exact (Set.mul_subset_mul (inter_subset_left.trans (hCsub.trans inter_subset_left))
    (inter_subset_left.trans (hCsub.trans inter_subset_left))).trans hAmul

/-- A decreasing sequence of open identity neighbourhoods, missing a given element, whose
intersection is a closed normal subgroup. -/
private theorem exists_chain {x : G} (hx : x ≠ 1) [T1Space G] :
    ∃ (U : ℕ → Set G) (M : Subgroup G), M.Normal ∧ IsClosed (M : Set G) ∧
      (M : Set G) = ⋂ j, closure (U j) ∧ (∀ j, IsOpen (U j)) ∧ (∀ j, (1 : G) ∈ U j) ∧
      Antitone U ∧ x ∉ M := by
  have hstep : ∀ V : {V : Set G // V ∈ 𝓝 (1 : G)}, ∃ W : {W : Set G // W ∈ 𝓝 (1 : G)},
      IsOpen W.val ∧ (1 : G) ∈ W.val ∧ W.val⁻¹ = W.val ∧ W.val * W.val ⊆ V.val ∧
        ∀ g : G, ∀ w ∈ W.val, g * w * g⁻¹ ∈ V.val := by
    intro V
    obtain ⟨W, hW, h1, h⟩ := exists_next V.property
    exact ⟨⟨W, hW.mem_nhds h1⟩, hW, h1, h⟩
  choose next hopen hone hinv hmul hconj using hstep
  let V₀ : {V : Set G // V ∈ 𝓝 (1 : G)} := ⟨{x}ᶜ, compl_singleton_mem_nhds hx.symm⟩
  let W : ℕ → {V : Set G // V ∈ 𝓝 (1 : G)} := fun n ↦ Nat.rec (next V₀) (fun _ V ↦ next V) n
  have hWopen : ∀ j, IsOpen (W j).val := fun j ↦ by cases j <;> exact hopen _
  have hWone : ∀ j, (1 : G) ∈ (W j).val := fun j ↦ by cases j <;> exact hone _
  have hWinv : ∀ j, (W j).val⁻¹ = (W j).val := fun j ↦ by cases j <;> exact hinv _
  have hWmul : ∀ j, (W (j + 1)).val * (W (j + 1)).val ⊆ (W j).val := fun j ↦ hmul _
  have hWconj : ∀ j, ∀ g : G, ∀ w ∈ (W (j + 1)).val, g * w * g⁻¹ ∈ (W j).val := fun j ↦ hconj _
  have hanti : Antitone fun j ↦ (W j).val := by
    refine antitone_nat_of_succ_le fun j a ha ↦ hWmul j ?_
    simpa using Set.mul_mem_mul ha (hWone (j + 1))
  have hcl : ∀ j, closure (W (j + 1)).val ⊆ (W j).val := by
    intro j z hz
    have hnhds : (fun w : G ↦ z⁻¹ * w) ⁻¹' (W (j + 1)).val ∈ 𝓝 z := by
      apply (continuous_const_mul z⁻¹).continuousAt.preimage_mem_nhds
      simpa using (hWopen (j + 1)).mem_nhds (hWone (j + 1))
    obtain ⟨w, hw, hwW⟩ := mem_closure_iff_nhds.1 hz _ hnhds
    have hw' : (z⁻¹ * w)⁻¹ ∈ (W (j + 1)).val :=
      (Set.ext_iff.1 (hWinv (j + 1)) _).1 (Set.inv_mem_inv.2 hw)
    have := hWmul j (Set.mul_mem_mul hwW hw')
    simpa [mul_assoc] using this
  have heq : ⋂ j, closure (W j).val = ⋂ j, (W j).val :=
    Subset.antisymm (subset_iInter fun j ↦ (iInter_subset _ (j + 1)).trans (hcl j))
      (iInter_mono fun _ ↦ subset_closure)
  let M : Subgroup G :=
    { carrier := ⋂ j, (W j).val
      one_mem' := mem_iInter.2 hWone
      mul_mem' := fun ha hb ↦ mem_iInter.2 fun j ↦
        hWmul j (Set.mul_mem_mul (mem_iInter.1 ha (j + 1)) (mem_iInter.1 hb (j + 1)))
      inv_mem' := fun ha ↦ mem_iInter.2 fun j ↦
        (Set.ext_iff.1 (hWinv j) _).1 (Set.inv_mem_inv.2 (mem_iInter.1 ha j)) }
  have hM : (M : Set G) = ⋂ j, closure (W j).val := heq.symm
  refine ⟨fun j ↦ (W j).val, M, ⟨fun a ha g ↦ mem_iInter.2 fun j ↦
      hWconj j g a (mem_iInter.1 ha (j + 1))⟩,
    hM ▸ isClosed_iInter fun _ ↦ isClosed_closure, hM, hWopen, hWone, hanti, fun h ↦ ?_⟩
  have h0 : x ∈ (W 0).val := mem_iInter.1 h 0
  have := hmul V₀ (Set.mul_mem_mul h0 (hone V₀))
  simp [V₀] at this

end CountablyCompact

/-- A closed normal subgroup `L` of `N` together with a family which is null and generates a
dense subgroup modulo `L`. Indices `(some M, k)` are unused until `L` lies strictly below `M`. -/
private structure Stage (N : Subgroup G) where
  L : Subgroup G
  y : Option (Subgroup G) × G → G
  normal : L.Normal
  closed : IsClosed (L : Set G)
  le : L ≤ N
  null : ∀ O : Set G, IsOpen O → (L : Set G) ⊆ O → {i | y i ∉ O}.Finite
  dense : Dense (Subgroup.closure (range y ∪ L) : Set G)
  fresh : ∀ M k, ¬ L < M → y (some M, k) ∈ L

private instance (N : Subgroup G) : Preorder (Stage N) where
  le a b := b.L ≤ a.L ∧ ∀ i, (a.y i)⁻¹ * b.y i ∈ a.L
  le_refl a := ⟨le_rfl, fun i ↦ by simp⟩
  le_trans a b c hab hbc := ⟨hbc.1.trans hab.1, fun i ↦ by
    have := a.L.mul_mem (hab.2 i) (hab.1 (hbc.2 i))
    simpa [mul_assoc] using this⟩

omit [IsTopologicalGroup G] in
private theorem Stage.compact {N : Subgroup G} (hN : IsCompact (N : Set G)) (s : Stage N) :
    IsCompact (s.L : Set G) :=
  hN.of_isClosed_subset s.closed s.le

private theorem Stage.null_coset {N : Subgroup G} (hN : IsCompact (N : Set G)) (s : Stage N)
    {O : Set G} (hO : IsOpen O) (hLO : (s.L : Set G) ⊆ O) :
    {i | ∃ l ∈ s.L, s.y i * l ∉ O}.Finite := by
  obtain ⟨V, hV, hVL⟩ := compact_open_separated_mul_left (s.compact hN) hO hLO
  refine (s.null (interior V * (s.L : Set G)) isOpen_interior.mul_right fun l hl ↦ ?_).subset ?_
  · simpa using Set.mul_mem_mul (mem_interior_iff_mem_nhds.2 hV) hl
  · rintro i ⟨l, hl, hil⟩ ⟨v, hv, l', hl', h⟩
    refine hil (hVL ?_)
    have h' : v * l' = s.y i := h
    rw [← h', mul_assoc]
    exact Set.mul_mem_mul (interior_subset hv) (s.L.mul_mem hl' hl)

private theorem Stage.bddAbove {N : Subgroup G} (hN : IsCompact (N : Set G))
    (c : Set (Stage N)) (hc : IsChain (· ≤ ·) c) (hne : c.Nonempty) : BddAbove c := by
  have : Nonempty c := hne.to_subtype
  have hdir : ∀ s t : c, ∃ u : c, s.val ≤ u.val ∧ t.val ≤ u.val := by
    intro s t
    rcases hc.total s.property t.property with h | h
    · exact ⟨t, h, le_rfl⟩
    · exact ⟨s, le_rfl, h⟩
  let L : Subgroup G := ⨅ s : c, s.val.L
  have hLcoe : (L : Set G) = ⋂ s : c, (s.val.L : Set G) := Subgroup.coe_iInf
  have hLle : ∀ s : c, L ≤ s.val.L := fun s ↦ iInf_le _ s
  have hLnormal : L.Normal := Subgroup.normal_iInf_normal fun s : c ↦ s.val.normal
  have hLclosed : IsClosed (L : Set G) := hLcoe ▸ isClosed_iInter fun s ↦ s.val.closed
  have hlift : ∀ i, ∃ z : G, ∀ s : c, (s.val.y i)⁻¹ * z ∈ s.val.L := by
    intro i
    let C : c → Set G := fun s ↦ (fun z ↦ (s.val.y i)⁻¹ * z) ⁻¹' (s.val.L : Set G)
    have hCclosed : ∀ s, IsClosed (C s) := fun s ↦ s.val.closed.preimage (by fun_prop)
    have hCcompact : ∀ s, IsCompact (C s) := fun s ↦
      (Homeomorph.mulLeft (s.val.y i)⁻¹).isCompact_preimage.2 (s.val.compact hN)
    have hmono : ∀ s u : c, s.val ≤ u.val → C u ⊆ C s := by
      intro s u h z hz
      have := s.val.L.mul_mem (h.2 i) (h.1 hz)
      simpa [C, mul_assoc] using this
    obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed C
      (fun s t ↦ by
        obtain ⟨u, hsu, htu⟩ := hdir s t
        exact ⟨u, hmono s u hsu, hmono t u htu⟩)
      (fun s ↦ ⟨s.val.y i, by simp [C]⟩) hCcompact hCclosed
    exact ⟨z, mem_iInter.1 hz⟩
  choose y hy using hlift
  have hback : ∀ (s : c) i, ∃ l ∈ s.val.L, s.val.y i * l = y i := fun s i ↦
    ⟨_, hy i s, by simp⟩
  have hsmall : ∀ O : Set G, IsOpen O → (L : Set G) ⊆ O → ∃ s : c, (s.val.L : Set G) ⊆ O := by
    intro O hO hLO
    refine exists_subset_nhds_of_isCompact' (V := fun s : c ↦ (s.val.L : Set G)) (fun s t ↦ ?_)
      (fun s ↦ s.val.compact hN) (fun s ↦ s.val.closed) (hO.mem_nhdsSet.2 (hLcoe ▸ hLO))
    obtain ⟨u, hsu, htu⟩ := hdir s t
    exact ⟨u, hsu.1, htu.1⟩
  have hnull : ∀ O : Set G, IsOpen O → (L : Set G) ⊆ O → {i | y i ∉ O}.Finite := by
    intro O hO hLO
    obtain ⟨s, hs⟩ := hsmall O hO hLO
    refine (s.val.null_coset hN hO hs).subset fun i hi ↦ ?_
    obtain ⟨l, hl, h⟩ := hback s i
    exact ⟨l, hl, h ▸ hi⟩
  have hdense : Dense (Subgroup.closure (range y ∪ L) : Set G) := by
    let K := (Subgroup.closure (range y ∪ L)).topologicalClosure
    have hKclosed : IsClosed (K : Set G) := Subgroup.isClosed_topologicalClosure _
    have hKsub : range y ∪ L ⊆ (K : Set G) :=
      Subgroup.subset_closure.trans (Subgroup.le_topologicalClosure _)
    have hmeet : ∀ (g : G) (s : c), ∃ z ∈ K, g⁻¹ * z ∈ s.val.L := by
      intro g s
      have := s.val.normal
      have hcoe : ((K ⊔ s.val.L : Subgroup G) : Set G) = (K : Set G) * (s.val.L : Set G) :=
        Subgroup.mul_normal _ _
      have hclosed : IsClosed ((K ⊔ s.val.L : Subgroup G) : Set G) :=
        hcoe ▸ hKclosed.mul_right_of_isCompact (s.val.compact hN)
      have hsub : Subgroup.closure (range s.val.y ∪ s.val.L) ≤ K ⊔ s.val.L := by
        rw [Subgroup.closure_le]
        rintro a (⟨i, rfl⟩ | ha)
        · obtain ⟨l, hl, h⟩ := hback s i
          rw [eq_mul_inv_of_mul_eq h]
          exact mul_mem (Subgroup.mem_sup_left (hKsub (Or.inl ⟨i, rfl⟩)))
            (Subgroup.mem_sup_right (inv_mem hl))
        · exact Subgroup.mem_sup_right ha
      have hg : g ∈ ((K ⊔ s.val.L : Subgroup G) : Set G) :=
        closure_minimal hsub hclosed (s.val.dense g)
      rw [hcoe] at hg
      obtain ⟨k, hk, l, hl, h⟩ := hg
      refine ⟨k, hk, ?_⟩
      have h' : k * l = g := h
      rw [← h']
      simpa [mul_assoc] using inv_mem hl
    intro g
    let C : c → Set G := fun s ↦ (K : Set G) ∩ (fun z ↦ g⁻¹ * z) ⁻¹' (s.val.L : Set G)
    have hCclosed : ∀ s, IsClosed (C s) := fun s ↦
      hKclosed.inter (s.val.closed.preimage (by fun_prop))
    have hCcompact : ∀ s, IsCompact (C s) := fun s ↦
      ((Homeomorph.mulLeft g⁻¹).isCompact_preimage.2 (s.val.compact hN)).inter_left hKclosed
    obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed C
      (fun s t ↦ by
        obtain ⟨u, hsu, htu⟩ := hdir s t
        exact ⟨u, inter_subset_inter_right _ (preimage_mono hsu.1),
          inter_subset_inter_right _ (preimage_mono htu.1)⟩)
      (fun s ↦ hmeet g s) hCcompact hCclosed
    rw [mem_iInter] at hz
    have hzK : z ∈ K := (hz (Classical.arbitrary c)).1
    have hzL : g⁻¹ * z ∈ (L : Set G) := by
      rw [hLcoe]
      exact mem_iInter.2 fun s ↦ (hz s).2
    have : g ∈ K := by
      have := mul_mem hzK (inv_mem (hKsub (Or.inr hzL)))
      simpa [mul_assoc] using this
    exact this
  have hfresh : ∀ M k, ¬ L < M → y (some M, k) ∈ L := by
    intro M k hM
    refine Subgroup.mem_iInf.2 fun s ↦ ?_
    obtain ⟨l, hl, h⟩ := hback s (some M, k)
    exact h ▸ mul_mem (s.val.fresh M k fun h' ↦ hM ((hLle s).trans_lt h')) hl
  obtain ⟨s₀⟩ := (inferInstance : Nonempty c)
  refine ⟨⟨L, y, hLnormal, hLclosed, (hLle s₀).trans s₀.val.le, hnull, hdense, hfresh⟩,
    fun s hs ↦ ⟨hLle ⟨s, hs⟩, fun i ↦ hy i ⟨s, hs⟩⟩⟩

private theorem Stage.exists_lt [T2Space G] [CountablyCompactSpace G] {N : Subgroup G}
    (hN : IsCompact (N : Set G)) (s : Stage N) (hs : s.L ≠ ⊥) :
    ∃ t : Stage N, s ≤ t ∧ ¬ t ≤ s := by
  classical
  obtain ⟨x, hxL, hx⟩ := s.L.bot_or_exists_ne_one.resolve_left hs
  obtain ⟨U, M, hMn, hMc, hM, hUo, hU1, hUa, hxM⟩ := exists_chain hx
  have := s.normal
  have hLc := s.compact hN
  let L' : Subgroup G := s.L ⊓ M
  have hL'le : L' ≤ s.L := inf_le_left
  have hL'lt : L' < s.L := lt_of_le_of_ne hL'le fun h ↦ hxM (h.symm.le hxL).2
  have hL'closed : IsClosed (L' : Set G) := s.closed.inter hMc
  have hL'mem : ∀ z ∈ s.L, (∀ j, z ∈ closure (U j)) → z ∈ L' := by
    intro z hz h
    refine ⟨hz, ?_⟩
    change z ∈ (M : Set G)
    rw [hM]
    exact mem_iInter.2 h
  -- the lifts of the old family
  have hlift : ∀ i, ∃ z : G, (s.y i)⁻¹ * z ∈ s.L ∧
      ∀ j, (∃ u ∈ U j, (s.y i)⁻¹ * u ∈ s.L) → z ∈ closure (U j) := by
    intro i
    let C : Set G := (fun z ↦ (s.y i)⁻¹ * z) ⁻¹' (s.L : Set G)
    have hCc : IsCompact C := (Homeomorph.mulLeft (s.y i)⁻¹).isCompact_preimage.2 hLc
    let J := {j : ℕ // (C ∩ U j).Nonempty}
    have h := hCc.inter_iInter_nonempty (fun j : J ↦ closure (U j.val)) (fun _ ↦ isClosed_closure)
      fun F ↦ by
        rcases F.eq_empty_or_nonempty with rfl | hF
        · exact ⟨s.y i, by simp [C], by simp⟩
        · obtain ⟨j, -, hj⟩ := F.exists_max_image (fun j ↦ j.val) hF
          obtain ⟨u, huC, huU⟩ := j.property
          exact ⟨u, huC, mem_iInter₂.2 fun k hk ↦ subset_closure (hUa (hj k hk) huU)⟩
    obtain ⟨z, hzC, hz⟩ := h
    refine ⟨z, hzC, fun j ⟨u, huU, huC⟩ ↦ ?_⟩
    exact mem_iInter.1 hz ⟨j, u, huC, huU⟩
  choose lift hliftL hliftU using hlift
  -- the new family
  have hfin : ∀ j, ∃ F : Finset G, (∀ b ∈ F, b ∈ s.L) ∧
      ∀ a ∈ s.L, ∃ b ∈ F, b⁻¹ * a ∈ U j := by
    intro j
    obtain ⟨F, hF, hcover⟩ := hLc.elim_nhds_subcover (fun b ↦ (fun a ↦ b⁻¹ * a) ⁻¹' U j)
      fun b _ ↦ by
        apply (continuous_const_mul b⁻¹).continuousAt.preimage_mem_nhds
        simpa using (hUo j).mem_nhds (hU1 j)
    refine ⟨F, hF, fun a ha ↦ ?_⟩
    obtain ⟨b, hb, h⟩ := mem_iUnion₂.1 (hcover ha)
    exact ⟨b, hb, h⟩
  choose F hFL hFcover using hfin
  have hstep : ∀ j a, ∃ d : G, a ∈ F (j + 1) → d ∈ s.L ∧ d ∈ U j ∧ ∃ b ∈ F j, b * d = a := by
    intro j a
    by_cases ha : a ∈ F (j + 1)
    · obtain ⟨b, hb, h⟩ := hFcover j a (hFL _ a ha)
      exact ⟨b⁻¹ * a, fun _ ↦ ⟨mul_mem (inv_mem (hFL j b hb)) (hFL _ a ha), h, b, hb, by simp⟩⟩
    · exact ⟨1, fun h ↦ absurd h ha⟩
  choose d hd using hstep
  let T : Set G := (F 0 : Set G) ∪ ⋃ j, d j '' (F (j + 1) : Set G)
  have hTL : T ⊆ s.L := by
    rintro a (ha | ha)
    · exact hFL 0 a ha
    · obtain ⟨j, b, hb, rfl⟩ := mem_iUnion.1 ha
      exact (hd j b hb).1
  have hTnull : ∀ O : Set G, IsOpen O → (L' : Set G) ⊆ O → (T \ O).Finite := by
    intro O hO hLO
    obtain ⟨j₀, hj₀⟩ : ∃ j, (s.L : Set G) ∩ closure (U j) ⊆ O := by
      refine exists_subset_nhds_of_isCompact' (V := fun j ↦ (s.L : Set G) ∩ closure (U j))
        (Antitone.directed_ge fun a b h ↦
          inter_subset_inter_right _ (closure_mono (hUa h)))
        (fun j ↦ hLc.inter_right isClosed_closure)
        (fun j ↦ s.closed.inter isClosed_closure) (hO.mem_nhdsSet.2 fun z hz ↦ hLO ?_)
      rw [mem_iInter] at hz
      exact hL'mem z (hz 0).1 fun j ↦ (hz j).2
    refine ((F 0).finite_toSet.union ((finite_Iio j₀).biUnion fun j _ ↦
      (F (j + 1)).finite_toSet.image (d j))).subset ?_
    rintro a ⟨ha | ha, haO⟩
    · exact Or.inl ha
    · obtain ⟨j, b, hb, rfl⟩ := mem_iUnion.1 ha
      refine Or.inr (mem_iUnion₂.2 ⟨j, ?_, b, hb, rfl⟩)
      by_contra hj
      have hj' : j₀ ≤ j := not_lt.1 hj
      exact haO (hj₀ ⟨(hd j b hb).1, subset_closure (hUa hj' (hd j b hb).2.1)⟩)
  let y : Option (Subgroup G) × G → G := fun i ↦
    if s.y i ∈ s.L then (if i.1 = some s.L ∧ i.2 ∈ T then i.2 else 1) else lift i
  have hyL : ∀ i, (s.y i)⁻¹ * y i ∈ s.L := by
    intro i
    by_cases h : s.y i ∈ s.L
    · refine mul_mem (inv_mem h) ?_
      simp only [y, ite_eq_left h]
      split_ifs with h'
      · exact hTL h'.2
      · exact one_mem _
    · simp only [y, ite_eq_right h]
      exact hliftL i
  have hTy : T ⊆ range y := by
    intro k hk
    have h : s.y (some s.L, k) ∈ s.L := s.fresh _ _ (lt_irrefl _)
    exact ⟨(some s.L, k), by simp [y, h, hk]⟩
  have hnull : ∀ O : Set G, IsOpen O → (L' : Set G) ⊆ O → {i | y i ∉ O}.Finite := by
    intro O hO hLO
    have hA : {i | s.y i ∉ s.L ∧ lift i ∉ O}.Finite := by
      by_contra hA
      let f := Set.Infinite.natEmbedding _ hA
      have hf : Injective fun n ↦ (f n).val := Subtype.val_injective.comp f.injective
      have hev : ∀ P : Option (Subgroup G) × G → Prop, {i | ¬ P i}.Finite →
          ∀ᶠ n in atTop, P (f n).val := by
        intro P hP
        rw [← Nat.cofinite_eq_atTop, eventually_cofinite]
        exact hP.preimage hf.injOn
      obtain ⟨p, hp⟩ := exists_clusterPt_seq fun n ↦ lift (f n).val
      have hpO : p ∈ Oᶜ :=
        hO.isClosed_compl.closure_subset (mem_closure_of_mapClusterPt hp
          (Eventually.of_forall fun n ↦ (f n).property.2))
      have hpL : p ∈ s.L := by
        by_contra hpL
        obtain ⟨P, Q, hPo, hQo, hLP, hpQ, hPQ⟩ := SeparatedNhds.of_isCompact_isCompact hLc
          (isCompact_singleton (x := p)) (disjoint_singleton_right.2 hpL)
        have h1 : ∀ᶠ n in atTop, lift (f n).val ∈ P := by
          refine (hev (fun i ↦ ∀ l ∈ s.L, s.y i * l ∈ P) ?_).mono fun n hn ↦ ?_
          · refine (s.null_coset hN hPo hLP).subset fun i hi ↦ ?_
            simpa using hi
          · simpa using hn _ (hliftL (f n).val)
        have h2 := mem_closure_of_mapClusterPt hp h1
        obtain ⟨z, hzQ, hzP⟩ := mem_closure_iff.1 h2 Q hQo (hpQ rfl)
        exact disjoint_left.1 hPQ hzP hzQ
      have hpU : ∀ j, p ∈ closure (U j) := by
        intro j
        have h1 : ∀ᶠ n in atTop, lift (f n).val ∈ closure (U j) := by
          refine (hev (fun i ↦ s.y i ∈ U j * (s.L : Set G)) ?_).mono fun n hn ↦ ?_
          · refine s.null _ (hUo j).mul_right fun l hl ↦ ?_
            simpa using Set.mul_mem_mul (hU1 j) hl
          · obtain ⟨u, hu, l, hl, h⟩ := hn
            refine hliftU _ j ⟨u, hu, ?_⟩
            have h' : u * l = s.y (f n).val := h
            rw [← h']
            simpa [mul_assoc] using inv_mem hl
        simpa using mem_closure_of_mapClusterPt hp h1
      exact hpO (hLO (hL'mem p hpL hpU))
    refine (hA.union ((hTnull O hO hLO).image fun k ↦ (some s.L, k))).subset fun i hi ↦ ?_
    have h1 : (1 : G) ∈ O := hLO (one_mem L')
    by_cases h : s.y i ∈ s.L
    · right
      simp only [mem_ofPred_eq, y, ite_eq_left h] at hi
      split_ifs at hi with h'
      · exact ⟨i.2, ⟨h'.2, hi⟩, by rw [← h'.1]⟩
      · exact absurd h1 hi
    · left
      simp only [mem_ofPred_eq, y, ite_eq_right h] at hi
      exact ⟨h, hi⟩
  have hdense : Dense (Subgroup.closure (range y ∪ L') : Set G) := by
    let K := (Subgroup.closure (range y ∪ L')).topologicalClosure
    have hKclosed : IsClosed (K : Set G) := Subgroup.isClosed_topologicalClosure _
    have hKsub : range y ∪ L' ⊆ (K : Set G) :=
      Subgroup.subset_closure.trans (Subgroup.le_topologicalClosure _)
    have hTK : T ⊆ (K : Set G) := hTy.trans (subset_union_left.trans hKsub)
    have hFK : ∀ j, ∀ a ∈ F j, a ∈ K := by
      intro j
      induction j with
      | zero => exact fun a ha ↦ hTK (Or.inl ha)
      | succ j ih =>
        intro a ha
        obtain ⟨-, -, b, hb, h⟩ := hd j a ha
        have hdK : d j a ∈ K := hTK (Or.inr (mem_iUnion.2 ⟨j, a, ha, rfl⟩))
        exact h ▸ mul_mem (ih b hb) hdK
    have hLK : ∀ a ∈ s.L, a ∈ K := by
      intro a ha
      let D : ℕ → Set G := fun j ↦
        ((s.L : Set G) ∩ closure (U j)) ∩ (fun z ↦ a * z⁻¹) ⁻¹' (K : Set G)
      have hDclosed : ∀ j, IsClosed (D j) := fun j ↦
        (s.closed.inter isClosed_closure).inter (hKclosed.preimage (by fun_prop))
      obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed D
        (Antitone.directed_ge fun m n h ↦ inter_subset_inter_left _
          (inter_subset_inter_right _ (closure_mono (hUa h))))
        (fun j ↦ by
          obtain ⟨b, hb, h⟩ := hFcover j a ha
          refine ⟨b⁻¹ * a, ⟨mul_mem (inv_mem (hFL j b hb)) ha, subset_closure h⟩, ?_⟩
          simpa using hFK j b hb)
        (fun j ↦ hLc.of_isClosed_subset (hDclosed j) fun _ hz ↦ hz.1.1) hDclosed
      rw [mem_iInter] at hz
      have hzL' : z ∈ L' := hL'mem z (hz 0).1.1 fun j ↦ (hz j).1.2
      have h1 : a * z⁻¹ ∈ K := (hz 0).2
      simpa using mul_mem h1 (hKsub (Or.inr hzL'))
    have hsub : Subgroup.closure (range s.y ∪ s.L) ≤ K := by
      rw [Subgroup.closure_le]
      rintro a (⟨i, rfl⟩ | ha)
      · have h1 : y i ∈ K := hKsub (Or.inl ⟨i, rfl⟩)
        have h2 := mul_mem h1 (inv_mem (hLK _ (hyL i)))
        simpa [mul_assoc] using h2
      · exact hLK a ha
    intro g
    exact closure_minimal hsub hKclosed (s.dense g)
  have hfresh : ∀ M' k, ¬ L' < M' → y (some M', k) ∈ L' := by
    intro M' k hM'
    have hne : M' ≠ s.L := fun h ↦ hM' (h ▸ hL'lt)
    have h : s.y (some M', k) ∈ s.L := by
      by_contra h
      exact h (s.fresh M' k fun h' ↦ hM' (hL'le.trans_lt h'))
    have : y (some M', k) = 1 := by simp [y, h, hne]
    exact this ▸ one_mem L'
  have hL'normal : L'.Normal := by
    have := hMn
    exact Subgroup.normal_inf_normal _ _
  refine ⟨⟨L', y, hL'normal, hL'closed, hL'le.trans s.le, hnull, hdense, hfresh⟩,
    ⟨hL'le, hyL⟩, fun h ↦ hL'lt.not_ge h.1⟩

private theorem finite_sdiff_of_isSuitableSet {Q : Type} [Group Q] [TopologicalSpace Q]
    [CountablyCompactSpace Q] {S : Set Q} (hS : IsSuitableSet S) {W : Set Q}
    (hW : IsOpen W) (h1 : (1 : Q) ∈ W) : (S \ W).Finite := by
  by_contra h
  obtain ⟨p, -, hp⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ (S \ W)) h
  have hcl : p ∈ closure (S \ W) := mem_closure_iff_clusterPt.2 hp.clusterPt
  have hpW : p ∉ W :=
    closure_minimal (t := Wᶜ) (fun a (ha : a ∈ S \ W) ↦ ha.2) hW.isClosed_compl hcl
  have hpS : p ∈ S := by
    rcases hS.2.2.1 (closure_mono sdiff_subset hcl) with rfl | h
    · exact absurd h1 hpW
    · exact h
  have := hS.2.1.to_subtype
  obtain ⟨V, hV, hVS⟩ := isOpen_induced_iff.1 (isOpen_discrete ({⟨p, hpS⟩} : Set S))
  have hpV : p ∈ V := by
    have : (⟨p, hpS⟩ : S) ∈ Subtype.val ⁻¹' V := hVS ▸ rfl
    exact this
  obtain ⟨a, ⟨haV, haS⟩, hap⟩ := accPt_iff_nhds.1 hp V (hV.mem_nhds hpV)
  have : (⟨a, haS.1⟩ : S) ∈ Subtype.val ⁻¹' V := haV
  rw [hVS] at this
  exact hap (congrArg Subtype.val this)

/-- **Question 9.26(1)**: in a countably compact group, a suitable set of the quotient by a
compact normal subgroup gives a suitable set of the group. -/
theorem proved : CountablyCompactQuotientByCompactNormalSuitableSetLifts := by
  intro G _ _ Q _ _ q hG hG2 hGcc hQ hQ2 hq hker hQS
  obtain ⟨S, hS⟩ := hQS
  classical
  have hqc : Continuous q := hq.continuous
  have hqs : Surjective q := hq.surjective
  let N : Subgroup G := q.ker
  have hNcoe : (N : Set G) = {g : G | q g = 1} := rfl
  have hNc : IsCompact (N : Set G) := hNcoe ▸ hker
  have hqo : IsOpenMap q := by
    intro O hO
    rw [← hq.isOpen_preimage]
    have : q ⁻¹' (q '' O) = O * (N : Set G) := by
      ext g
      constructor
      · rintro ⟨a, ha, h⟩
        refine ⟨a, ha, a⁻¹ * g, ?_, by simp⟩
        change q (a⁻¹ * g) = 1
        simp [h]
      · rintro ⟨a, ha, n, hn, rfl⟩
        have hn' : q n = 1 := hn
        exact ⟨a, ha, by simp [hn']⟩
    exact this ▸ hO.mul_right
  have hQcc : CountablyCompactSpace Q := by
    refine ⟨?_⟩
    have := CountablyCompactSpace.isCountablyCompact_univ.image (A := (univ : Set G)) hqc
    rwa [image_univ, hqs.range_eq] at this
  have hbase : Nonempty (Stage N) := by
    let σ : Q → G := surjInv hqs
    have hσ : ∀ a, q (σ a) = a := surjInv_eq hqs
    let y : Option (Subgroup G) × G → G := fun i ↦
      if i.1 = none ∧ i.2 ∈ σ '' S then i.2 else 1
    have hnull : ∀ O : Set G, IsOpen O → (N : Set G) ⊆ O → {i | y i ∉ O}.Finite := by
      intro O hO hNO
      obtain ⟨V, hV, hNV⟩ := compact_open_separated_mul_right hNc hO hNO
      have hfin := finite_sdiff_of_isSuitableSet hS (hqo _ (isOpen_interior (s := V)))
        ⟨1, mem_interior_iff_mem_nhds.2 hV, map_one q⟩
      refine (hfin.image fun a ↦ ((none : Option (Subgroup G)), σ a)).subset fun i hi ↦ ?_
      simp only [mem_ofPred_eq, y] at hi
      split_ifs at hi with h
      · obtain ⟨h1, a, ha, h2⟩ := h
        refine ⟨a, ⟨ha, ?_⟩, ?_⟩
        · rintro ⟨v, hv, hva⟩
          refine hi (hNV ⟨i.2 * v⁻¹, ?_, v, interior_subset hv, by simp⟩)
          change q (i.2 * v⁻¹) = 1
          rw [map_mul, map_inv, ← h2, hσ, hva, mul_inv_cancel]
        · change ((none : Option (Subgroup G)), σ a) = i
          rw [h2, ← h1]
      · exact absurd (hNO (one_mem N)) hi
    have hdense : Dense (Subgroup.closure (range y ∪ N) : Set G) := by
      let H := Subgroup.closure (range y ∪ N)
      have hNH : ∀ n ∈ N, n ∈ H := fun n hn ↦ Subgroup.subset_closure (Or.inr hn)
      have hSH : Subgroup.closure S ≤ H.map q := by
        rw [Subgroup.closure_le]
        intro a ha
        refine ⟨σ a, Subgroup.subset_closure (Or.inl ⟨(none, σ a), ?_⟩), hσ a⟩
        exact ite_eq_left ⟨rfl, a, ha, rfl⟩
      refine (hS.2.2.2.preimage hqo).mono fun g hg ↦ ?_
      obtain ⟨h, hh, hhg⟩ := hSH hg
      have hmem : h⁻¹ * g ∈ N := by
        change q (h⁻¹ * g) = 1
        simp [hhg]
      have := mul_mem hh (hNH _ hmem)
      rwa [mul_inv_cancel_left] at this
    have hfresh : ∀ M k, ¬ N < M → y (some M, k) ∈ N := by
      intro M k _
      have : y (some M, k) = 1 := by simp [y]
      exact this ▸ one_mem N
    exact ⟨⟨N, y, MonoidHom.normal_ker q, hNcoe ▸ isClosed_singleton.preimage hqc, le_rfl,
      hnull, hdense, hfresh⟩⟩
  obtain ⟨m, hm⟩ := zorn_le_nonempty (α := Stage N) fun c hc hne ↦ Stage.bddAbove hNc c hc hne
  have hmL : m.L = ⊥ := by
    by_contra h
    obtain ⟨t, hmt, htm⟩ := m.exists_lt hNc h
    exact htm (hm hmt)
  have hnull : ∀ O : Set G, IsOpen O → (1 : G) ∈ O → {i | m.y i ∉ O}.Finite :=
    fun O hO h1 ↦ m.null O hO (by simpa [hmL] using h1)
  let T : Set G := range m.y \ {1}
  have hsep : ∀ p : G, p ≠ 1 → ∃ W : Set G, IsOpen W ∧ p ∈ W ∧ (T ∩ W).Finite := by
    intro p hp
    obtain ⟨O, W, hO, hW, h1, hpW, hOW⟩ := t2_separation hp.symm
    refine ⟨W, hW, hpW, ((hnull O hO h1).image m.y).subset ?_⟩
    rintro a ⟨⟨⟨i, rfl⟩, -⟩, haW⟩
    exact ⟨i, fun h ↦ disjoint_left.1 hOW h haW, rfl⟩
  refine ⟨T, fun h ↦ h.2 rfl, ?_, ?_, ?_⟩
  · refine ⟨discreteTopology_iff_isOpen_singleton.2 fun ⟨p, hp⟩ ↦ ?_⟩
    obtain ⟨W, hW, hpW, hfin⟩ := hsep p hp.2
    refine isOpen_induced_iff.2 ⟨W \ ((T ∩ W) \ {p}), hW.sdiff hfin.sdiff.isClosed, ?_⟩
    ext ⟨a, ha⟩
    simp only [mem_preimage, Set.mem_sdiff, mem_inter_iff, mem_singleton_iff, Subtype.mk.injEq]
    constructor
    · rintro ⟨haW, h⟩
      by_contra hap
      exact h ⟨⟨ha, haW⟩, hap⟩
    · rintro rfl
      exact ⟨hpW, fun h ↦ h.2 rfl⟩
  · intro p hp
    by_cases hp1 : p = 1
    · exact Or.inl hp1
    · right
      obtain ⟨W, hW, hpW, hfin⟩ := hsep p hp1
      have h : p ∈ closure (T ∩ W) := by
        rw [inter_comm]
        exact hW.inter_closure ⟨hpW, hp⟩
      rw [hfin.isClosed.closure_eq] at h
      exact h.1
  · have hle : Subgroup.closure (range m.y ∪ m.L) ≤ Subgroup.closure T := by
      rw [Subgroup.closure_le]
      rintro a (⟨i, rfl⟩ | ha)
      · by_cases h : m.y i = 1
        · exact h ▸ one_mem _
        · exact Subgroup.subset_closure ⟨⟨i, rfl⟩, h⟩
      · rw [hmL] at ha
        have : a = 1 := by simpa using ha
        exact this ▸ one_mem _
    exact m.dense.mono hle

end TopologyByExample.OpenProblems.Resolved.TbeOp3972
