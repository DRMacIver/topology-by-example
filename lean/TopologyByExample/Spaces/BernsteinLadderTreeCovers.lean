/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinLadderTree
import all TopologyByExample.Spaces.LadderTree
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.InductiveDimension.Classes
import Mathlib.Topology.ClopenBox

/-!
# Covers of compact sets in the ladder tree with Bernstein exceptional sets

Every k-cover has a countable k-subcover, but the space is not k-Menger. For the first statement,
the part of a compact set below a countable limit ordinal is covered by finitely many sets from a
countable list, inside a given open set. Closing off under a choice of members of the cover
handles all compact sets that omit the branch at that ordinal, and no compact set contains the
branches at a suitable sequence of ordinals.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Order

namespace TopologyByExample.BernsteinLadderTree

open OrdinalCombinatorics CoverGames
open LadderTree (I)
open Space

/-! ### The space is not k-Menger -/

/-- Uncountably many codes accumulate at a point of the Bernstein set of the empty sequence. -/
private theorem exists_condensation :
    ∃ z ∈ piece [], ∀ W ∈ 𝓝 z, ¬(code ⁻¹' W).Countable := by
  by_contra! h
  let D : Set Cantor := {z | ∀ W ∈ 𝓝 z, ¬(code ⁻¹' W).Countable}
  have hD : IsClosed D := by
    refine isClosed_of_closure_subset fun z hz W hW ↦ ?_
    obtain ⟨V, hVW, hV, hzV⟩ := mem_nhds_iff.mp hW
    obtain ⟨y, hyV, hy⟩ := mem_closure_iff.mp hz V hV hzV
    exact fun hc ↦ hy V (hV.mem_nhds hyV) (hc.mono (preimage_mono hVW))
  have hDc : D.Countable := by
    by_contra hn
    obtain ⟨z, hz, hzp⟩ := piece_meets [] hD hn
    obtain ⟨W, hW, hc⟩ := h z hzp
    exact hz W hW hc
  have hloc (z) (hz : z ∈ Dᶜ) : ∃ W ∈ 𝓝 z, (code ⁻¹' W).Countable := by
    by_contra! hn
    exact hz hn
  choose! W hW hWc using hloc
  obtain ⟨t, ht, htD, hcov⟩ :=
    (HereditarilyLindelofSpace.isLindelof Dᶜ).elim_nhds_subcover W hW
  have huniv : (univ : Set I).Countable := by
    refine ((hDc.preimage code_injective).union
      (ht.biUnion fun z hz ↦ hWc z (htD z hz))).mono fun a _ ↦ ?_
    by_cases ha : code a ∈ D
    · exact Or.inl ha
    · obtain ⟨z, hz, h⟩ := mem_iUnion₂.mp (hcov ha)
      exact Or.inr (mem_biUnion hz h)
  obtain ⟨b, hb⟩ := exists_bound_of_countable huniv
  exact lt_irrefl b (hb (mem_univ b))

private theorem countable_leaves {K : Set Space} (hK : IsCompact K) :
    {a | leaf [a] ∈ K}.Countable := by
  by_contra hS
  have hn : ¬(closure (code '' {a | leaf [a] ∈ K})).Countable := fun hc ↦
    hS (countable_of_injective_of_countable_image code_injective.injOn (hc.mono subset_closure))
  obtain ⟨c⟩ : Nonempty I := inferInstance
  obtain ⟨z, hz, hzc⟩ := piece_meets [c] isClosed_closure hn
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.mp hz
  choose a ha he using hu
  obtain ⟨p, -, φ, hφ, hp⟩ := isSeqCompact hK ha
  have hlim' : Tendsto (code ∘ a) atTop (𝓝 z) := hlim.congr fun n ↦ (he n).symm
  rcases isolated_or p with h | ⟨t, rfl⟩
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (hp.eventually (h.mem_nhds rfl))
    have hconst : ∀ᶠ n in atTop, (code ∘ a ∘ φ) n = code (a (φ N)) := by
      filter_upwards [eventually_ge_atTop N] with n hn
      have h1 : leaf [a (φ n)] = leaf [a (φ N)] := (hN n hn).trans (hN N le_rfl).symm
      simpa using congrArg code (List.cons.inj (leaf.inj h1)).1
    have h2 : z = code (a (φ N)) := tendsto_nhds_unique (hlim'.comp hφ.tendsto_atTop)
      (tendsto_const_nhds.congr' (hconst.mono fun _ h ↦ h.symm))
    exact code_notMem _ _ (h2 ▸ hzc)
  · obtain ⟨ψ, hψ, b, y, hy, hb, h⟩ := exists_subseq hp (.of_forall fun _ ↦ Space.noConfusion)
    rcases h with h | h
    · have hpre (n) := leaf_mem_cone.mp (h n)
      have ht : t = [] := by
        have := (hpre 0).length_le
        simpa using this
      subst ht
      have hab : a ∘ φ ∘ ψ = b := funext fun n ↦ by
        simpa using (List.cons.inj ((hpre n).eq_of_length rfl)).1.symm
      have : z = y := tendsto_nhds_unique (hlim'.comp (hφ.comp hψ).tendsto_atTop) (by
        rw [Function.comp_assoc, hab]; exact hb)
      exact List.cons_ne_nil c [] (piece_inj hzc (this ▸ hy))
    · exact Space.noConfusion (h 0)

/-- Finitely many members of each of a sequence of k-covers need not form a k-cover. -/
theorem not_kMenger : ¬Wins .compact .fin .sequence Space := by
  classical
  rintro ⟨F, _, hw⟩
  obtain ⟨z, hz, hcon⟩ := exists_condensation
  obtain ⟨W, hW⟩ := (𝓝 z).exists_antitone_basis
  let U (n : ℕ) : Set (Set Space) := {u | ∃ a, code a ∈ W n ∧ ({leaf [a]}ᶜ : Set Space) = u}
  have hfree (n : ℕ) {A : Set I} (hA : A.Countable) : ∃ a, code a ∈ W n ∧ a ∉ A := by
    by_contra! h
    exact hcon _ (hW.mem n) (hA.mono h)
  have hU (n : ℕ) : Legal .compact (U n) := by
    refine ⟨?_, ?_, ?_, fun K hK ↦ ?_⟩
    · obtain ⟨a, ha, -⟩ := hfree n countable_empty
      exact ⟨_, a, ha, rfl⟩
    · rintro _ ⟨a, _, rfl⟩
      exact isOpen_compl_singleton
    · rintro _ ⟨a, _, he⟩
      have ha : leaf [a] ∈ ({leaf [a]}ᶜ : Set Space) := he ▸ mem_univ _
      exact ha rfl
    · obtain ⟨a, ha, hn⟩ := hfree n (countable_leaves (show IsCompact K from hK))
      exact ⟨_, ⟨a, ha, rfl⟩, subset_compl_singleton_iff.mpr hn⟩
  obtain ⟨hs, hc⟩ := hw U hU
  let P (n : ℕ) : Set Space := {p | ∃ a, p = leaf [a] ∧ {leaf [a]}ᶜ ∈ F U n}
  have hP (n) : (P n).Finite := by
    refine Set.Finite.of_finite_image (f := fun p : Space ↦ ({p} : Set Space))
      (((hs n).2.image compl).subset ?_) singleton_injective.injOn
    rintro _ ⟨_, ⟨a, rfl, ha⟩, rfl⟩
    exact ⟨_, ha, compl_compl _⟩
  have hnear (n) (a : I) (ha : leaf [a] ∈ P n) : code a ∈ W n := by
    obtain ⟨a', he, ha'⟩ := ha
    obtain ⟨a'', ha'', he'⟩ := (hs n).1 ha'
    have h1 := leaf.inj he
    have h2 := leaf.inj (singleton_injective (compl_injective he'))
    rwa [(List.cons.inj h1).1, ← (List.cons.inj h2).1]
  have hK : IsCompact (insert (nd []) (⋃ n, P n)) := by
    refine isCompact_iff_finite_subcover.mpr fun V ho hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
    have hsm := (ho i [] hi).1
    obtain ⟨N, -, hN⟩ := hW.toHasBasis.mem_iff.mp (isClosed_closure.isOpen_compl.mem_nhds
      fun hc ↦ disjoint_left.mp hsm hc hz)
    have hf : (insert (nd []) (⋃ n, P n) \ V i).Finite := by
      refine ((finite_Iic N).biUnion fun n _ ↦ hP n).subset ?_
      rintro x ⟨rfl | hx, hn⟩
      · exact (hn hi).elim
      obtain ⟨n, hx⟩ := mem_iUnion.mp hx
      refine mem_biUnion (by_contra fun h ↦ ?_) hx
      obtain ⟨a, rfl, _⟩ := id hx
      have ha := hN (hW.antitone (le_of_not_ge h) (hnear n a hx))
      refine ha (subset_closure (mem_image_of_mem code fun h ↦ hn (h ?_)))
      exact leaf_mem_cone.mpr List.prefix_rfl
    obtain ⟨T, hT⟩ := hf.isCompact.elim_finite_subcover V ho (sdiff_subset.trans hcov)
    refine ⟨insert i T, fun x hx ↦ ?_⟩
    by_cases h : x ∈ V i
    · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
    · obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp (hT ⟨hx, h⟩)
      exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hjx⟩
  obtain ⟨u, hu, hKu⟩ := hc _ hK
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  obtain ⟨a, _, rfl⟩ := (hs n).1 hn
  exact hKu (mem_insert_of_mem _ (mem_iUnion.mpr ⟨n, a, rfl, hn⟩)) rfl

/-! ### Points below a countable ordinal -/

/-- The points with all terms and indices below a countable ordinal. -/
private def Below (g : I) : Space → Prop
  | base x => x ∈ LadderTree.lower g
  | leaf t => ∀ b ∈ t, b < g
  | shared a => a < g

private theorem below_nd {g : I} {t : List I} : Below g (nd t) ↔ ∀ b ∈ t, b < g := by
  simp [Below, LadderTree.lower]

private theorem Below.mono {g h : I} (hgh : g ≤ h) {p : Space} (hp : Below g p) : Below h p := by
  cases p with
  | base x => exact LadderTree.lower_mono hgh hp
  | leaf t => exact fun b hb ↦ (hp b hb).trans_le hgh
  | shared a => exact lt_of_lt_of_le hp hgh

private theorem countable_below (g : I) : {p | Below g p}.Countable := by
  refine (((LadderTree.countable_lower g).image base).union
    (((LadderTree.countable_lists g).image leaf).union
      ((to_countable (Iio g)).image shared))).mono ?_
  rintro (x | t | a) h
  · exact Or.inl ⟨x, h, rfl⟩
  · exact Or.inr (Or.inl ⟨t, h, rfl⟩)
  · exact Or.inr (Or.inr ⟨a, h, rfl⟩)

private theorem exit (d : LimitStage) {p : Space} (hp : p ≠ base (.branch d))
    (hl : ¬Below d.val p) : (∃ a, d.val ≤ a ∧ p = shared a) ∨
      ∃ t : List I, (∀ b ∈ t, b < d.val) ∧ ∃ a, d.val ≤ a ∧ p ∈ cone (t ++ [a]) := by
  cases p with
  | base x =>
    obtain ⟨t, ht, a, ha, h⟩ := LadderTree.exit d (fun h ↦ hp (h ▸ rfl)) hl
    exact Or.inr ⟨t, ht, a, ha, base_mem_cone.mpr h⟩
  | leaf s =>
    obtain ⟨t, ht, a, ha, h⟩ := LadderTree.exit d (x := .node s) LadderTree.Space.noConfusion
      fun h ↦ hl (below_nd.mp h)
    exact Or.inr ⟨t, ht, a, ha, leaf_mem_cone.mpr (LadderTree.mem_cone_node.mp h)⟩
  | shared a => exact Or.inl ⟨a, not_lt.mp hl, rfl⟩

private theorem prefix_exit {g : I} {s t : List I} {a : I} {p : Space} (hs : ∀ b ∈ s, b < g)
    (ha : g ≤ a) (hps : p ∈ cone s) (hpt : p ∈ cone (t ++ [a])) : s <+: t := by
  obtain ⟨ht, he⟩ := mem_cone_append.mp hpt
  by_cases hl : t.length < s.length
  · have : s[t.length] = a := Option.some.inj ((entry_of_mem hps hl).symm.trans he)
    exact ((hs _ (List.getElem_mem hl)).not_ge (this ▸ ha)).elim
  · refine List.prefix_iff_getElem?.mpr fun i hi ↦ ?_
    have hi' := hi.trans_le (not_lt.mp hl)
    rw [List.getElem?_eq_getElem hi']
    exact (entry_of_mem ht hi').symm.trans (entry_of_mem hps hi)

private theorem exit_unique {g : I} {s t : List I} {a b : I} {p : Space} (hs : ∀ b ∈ s, b < g)
    (ht : ∀ b ∈ t, b < g) (ha : g ≤ a) (hb : g ≤ b) (hps : p ∈ cone (s ++ [a]))
    (hpt : p ∈ cone (t ++ [b])) : s = t :=
  (prefix_exit hs hb (mem_cone_append.mp hps).1 hpt).eq_of_length_le
    (prefix_exit ht ha (mem_cone_append.mp hpt).1 hps).length_le

/-! ### A countable list of sets below each countable ordinal -/

/-- Names for a point, a union of cones over one-term extensions, or a set of points outside the
tree. -/
private abbrev Name := Space ⊕ (List I × Clopens Cantor) ⊕ Clopens Cantor

/-- The set with a given name. -/
private def carrier : Name → Set Space
  | .inl p => {p}
  | .inr (.inl (t, N)) => ⋃ a ∈ {a | code a ∉ N}, cone (t ++ [a])
  | .inr (.inr N) => shared '' {a | code a ∉ N}

private def NameBelow (g : I) : Name → Prop
  | .inl p => Below g p
  | .inr (.inl (t, _)) => ∀ b ∈ t, b < g
  | .inr (.inr _) => True

private theorem NameBelow.mono {g h : I} (hgh : g ≤ h) {q : Name} (hq : NameBelow g q) :
    NameBelow h q := by
  rcases q with p | ⟨t, N⟩ | N
  · exact Below.mono hgh hq
  · exact fun b hb ↦ (hq b hb).trans_le hgh
  · trivial

private theorem countable_names (g : I) : {q | NameBelow g q}.Countable := by
  have : Countable (Clopens Cantor) := Clopens.countable_iff_secondCountable.mpr inferInstance
  refine (((countable_below g).image Sum.inl).union
    ((((LadderTree.countable_lists g).prod countable_univ).image (Sum.inr ∘ Sum.inl)).union
      (countable_range (Sum.inr ∘ Sum.inr)))).mono ?_
  rintro (p | ⟨t, N⟩ | N) h
  · exact Or.inl ⟨p, h, rfl⟩
  · exact Or.inr (Or.inl ⟨(t, N), ⟨h, trivial⟩, rfl⟩)
  · exact Or.inr (Or.inr ⟨N, rfl⟩)

private theorem exists_bound_name {d : I} (hd : IsSuccLimit d) {q : Name} (hq : NameBelow d q) :
    ∃ a < d, NameBelow a q := by
  have hpt {b : I} (hb : b < d) : ∃ a < d, b < a := by
    obtain ⟨a, ha, had⟩ := hd.lt_iff_nonempty_Ioo.1 hb
    exact ⟨a, had, ha⟩
  rcases q with (x | t | b) | ⟨t, N⟩ | N
  · rcases hq with ⟨t, ht, rfl⟩ | ⟨e, he, rfl⟩
    · obtain ⟨a, ha, h⟩ := LadderTree.list_bound hd t ht
      exact ⟨a, ha, Or.inl ⟨t, h, rfl⟩⟩
    · obtain ⟨a, ha, h⟩ := hpt he
      exact ⟨a, ha, Or.inr ⟨e, h, rfl⟩⟩
  · exact LadderTree.list_bound hd t hq
  · exact hpt hq
  · exact LadderTree.list_bound hd t hq
  · obtain ⟨a, ha, -⟩ := LadderTree.list_bound hd [] (by simp)
    exact ⟨a, ha, trivial⟩

private theorem exists_bound_names {d : I} (hd : IsSuccLimit d) (G : Finset Name)
    (hG : ∀ q ∈ G, NameBelow d q) : ∃ a < d, ∀ q ∈ G, NameBelow a q := by
  classical
  induction G using Finset.induction_on with
  | empty =>
    obtain ⟨a, ha, -⟩ := LadderTree.list_bound hd [] (by simp)
    exact ⟨a, ha, by simp⟩
  | insert q G _ ih =>
    obtain ⟨a, ha, h⟩ := ih fun q hq ↦ hG q (Finset.mem_insert_of_mem hq)
    obtain ⟨b, hb, h'⟩ := exists_bound_name hd (hG q (Finset.mem_insert_self _ _))
    refine ⟨max a b, max_lt ha hb, fun r hr ↦ ?_⟩
    rcases Finset.mem_insert.mp hr with rfl | hr
    · exact h'.mono (le_max_right _ _)
    · exact (h r hr).mono (le_max_left _ _)

/-- A clopen set containing the codes of a small set and omitting a point of the Bernstein set. -/
private theorem exists_clopen {t : List I} {S : Set I} (h : Small t S) {y : Cantor}
    (hy : y ∈ piece t) : ∃ N : Clopens Cantor, y ∉ N ∧ ∀ a, code a ∉ N → a ∉ S := by
  obtain ⟨V, hV, hyV, hVS⟩ := exists_isClopen_mem_of_isOpen
    isClosed_closure.isOpen_compl (fun hc ↦ disjoint_left.mp h hc hy)
  exact ⟨⟨Vᶜ, hV.compl⟩, fun h ↦ h hyV, fun a ha haS ↦
    hVS (not_not.mp ha) (subset_closure (mem_image_of_mem code haS))⟩

/-- A convergent sequence of points below an ordinal has infinitely many terms in a set from the
list inside a given neighbourhood of the limit. -/
private theorem exists_name {g : I} {V : Set Space} (hV : IsOpen V) {x : ℕ → Space} {p : Space}
    (hx : Tendsto x atTop (𝓝 p)) (hp : p ∈ V) (hb : ∀ n, Below g (x n)) :
    ∃ q, NameBelow g q ∧ carrier q ⊆ V ∧ ∃ᶠ n in atTop, x n ∈ carrier q := by
  by_cases he : ∃ᶠ n in atTop, x n = p
  · obtain ⟨n, hn⟩ := he.exists
    exact ⟨.inl p, hn ▸ hb n, singleton_subset_iff.mpr hp, he⟩
  rw [not_frequently] at he
  rcases isolated_or p with h | ⟨t, rfl⟩
  · obtain ⟨n, h1, h2⟩ := (he.and (hx.eventually (h.mem_nhds rfl))).exists
    exact (h1 h2).elim
  obtain ⟨φ, hφ, a, y, hy, ha, h⟩ := exists_subseq hx he
  have hfr {P : Space → Prop} (hP : ∀ᶠ n in atTop, P (x (φ n))) : ∃ᶠ n in atTop, P (x n) :=
    hφ.tendsto_atTop.frequently hP.frequently
  rcases h with h | h
  · obtain ⟨N, hyN, hN⟩ := exists_clopen (hV t hp).1 hy
    refine ⟨.inr (.inl (t, N)), ?_, iUnion₂_subset fun b hb ↦ not_not.mp (hN b hb), hfr ?_⟩
    · intro b hbt
      have hbx := hb (φ 0)
      have hpre {s : List I} (hs : ∀ b ∈ s, b < g) (h : t ++ [a 0] <+: s) : b < g :=
        hs b (h.subset (List.mem_append_left _ hbt))
      have h0 := h 0
      revert hbx h0
      cases x (φ 0) with
      | base z =>
        rintro (⟨s, hs, rfl⟩ | ⟨e, he, rfl⟩) h0
        · exact hpre hs (nd_mem_cone.mp h0)
        · obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp hbt
          have := entry_of_mem (mem_cone_append.mp h0).1 hi
          have : LadderTree.rung e i = t[i] := Option.some.inj this
          exact this ▸ (LadderTree.rung_lt e i).trans he
      | leaf s => exact fun hs h0 ↦ hpre hs (leaf_mem_cone.mp h0)
      | shared c => exact fun _ h0 ↦ (shared_notMem_cone h0).elim
    · filter_upwards [ha.eventually (N.isClopen.compl.isOpen.mem_nhds hyN)] with n hn
      exact mem_biUnion (show a n ∈ {a | code a ∉ N} from hn) (h n)
  · obtain ⟨N, hyN, hN⟩ := exists_clopen (hV t hp).2 hy
    refine ⟨.inr (.inr N), trivial, ?_, hfr ?_⟩
    · rintro _ ⟨b, hb, rfl⟩
      exact not_not.mp (hN b hb)
    · filter_upwards [ha.eventually (N.isClopen.compl.isOpen.mem_nhds hyN)] with n hn
      exact ⟨a n, hn, (h n).symm⟩

/-- Finitely many sets from the list cover the part of a compact set below an ordinal, inside a
given open set. -/
private theorem exists_names (g : I) {K V : Set Space} (hK : IsCompact K) (hV : IsOpen V)
    (hKV : K ⊆ V) : ∃ G : Finset Name, (∀ q ∈ G, NameBelow g q ∧ carrier q ⊆ V) ∧
      ∀ p ∈ K, Below g p → ∃ q ∈ G, p ∈ carrier q := by
  classical
  by_contra! h
  let 𝒢 : Set Name := {q | NameBelow g q ∧ carrier q ⊆ V}
  have hne : 𝒢.Nonempty := by
    obtain ⟨p, hp, hpg, -⟩ := h ∅ (by simp)
    exact ⟨.inl p, hpg, singleton_subset_iff.mpr (hKV hp)⟩
  obtain ⟨e, he⟩ := ((countable_names g).mono fun q hq ↦ hq.1 : 𝒢.Countable).exists_eq_range hne
  have hx (n : ℕ) : ∃ p ∈ K, Below g p ∧ ∀ i ≤ n, p ∉ carrier (e i) := by
    obtain ⟨p, hp, hpg, hq⟩ := h ((Finset.range (n + 1)).image e) fun q hq ↦ by
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hq
      exact (he ▸ mem_range_self i : e i ∈ 𝒢)
    exact ⟨p, hp, hpg, fun i hi ↦ hq _ (Finset.mem_image_of_mem e
      (Finset.mem_range.mpr (Nat.lt_succ_of_le hi)))⟩
  choose x hxK hxg hxe using hx
  obtain ⟨p, hp, φ, hφ, hlim⟩ := isSeqCompact hK hxK
  obtain ⟨q, hq, hqV, hfr⟩ := exists_name hV hlim (hKV hp) fun n ↦ hxg _
  obtain ⟨i, rfl⟩ : q ∈ range e := he ▸ (⟨hq, hqV⟩ : q ∈ 𝒢)
  obtain ⟨n, hn, hin⟩ := (hfr.and_eventually (eventually_ge_atTop i)).exists
  exact hxe (φ n) i (hin.trans (hφ.id_le n)) hn

/-! ### Adding the finite sequences where points leave the part below an ordinal -/

private theorem exists_hull (d : LimitStage) {K : Set Space} (hK : IsCompact K) :
    ∃ K', IsCompact K' ∧ K ⊆ K' ∧ nd [] ∈ K' ∧ ∀ p ∈ K, ∀ t : List I, (∀ b ∈ t, b < d.val) →
      ∀ a, d.val ≤ a → p ∈ cone (t ++ [a]) → nd t ∈ K' := by
  let Q : Set Space := {q | ∃ p ∈ K, ∃ t : List I, (∀ b ∈ t, b < d.val) ∧
    ∃ a, d.val ≤ a ∧ p ∈ cone (t ++ [a]) ∧ q = nd t}
  let K₀ := insert (nd []) K
  have hK₀ : IsCompact K₀ := hK.insert _
  have hseq : IsSeqCompact (K₀ ∪ Q) := by
    intro u hu
    by_cases h₀ : ∃ᶠ n in atTop, u n ∈ K₀
    · obtain ⟨p, hp, φ, hφ, h⟩ := (isSeqCompact hK₀).subseq_of_frequently_in h₀
      exact ⟨p, Or.inl hp, φ, hφ, h⟩
    have hQ : ∃ᶠ n in atTop, u n ∈ Q :=
      ((not_frequently.mp h₀).mono fun n hn ↦ (hu n).resolve_left hn).frequently
    obtain ⟨φ, hφ, hQ⟩ := extraction_of_frequently_atTop hQ
    choose p hp t ht a ha hpt hut using hQ
    obtain ⟨q, hq, ψ, hψ, hlim⟩ := isSeqCompact hK hp
    have hconst {χ : ℕ → ℕ} (hχ : StrictMono χ) {c : Space} (hc : ∃ᶠ n in atTop, u (χ n) = c) :
        ∃ c ∈ K₀ ∪ Q, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 c) := by
      obtain ⟨θ, hθ, h⟩ := extraction_of_frequently_atTop hc
      exact ⟨c, h 0 ▸ hu _, χ ∘ θ, hχ.comp hθ, tendsto_const_nhds.congr fun n ↦ (h n).symm⟩
    by_cases he : ∃ᶠ n in atTop, p (ψ n) = q
    · obtain ⟨m, hm⟩ := he.exists
      refine hconst (hφ.comp hψ) (c := u (φ (ψ m))) (he.mono fun n hn ↦ ?_)
      change u (φ (ψ n)) = _
      rw [hut, hut, exit_unique (ht _) (ht _) (ha _) (ha _) (hn ▸ hpt (ψ n)) (hm ▸ hpt (ψ m))]
    rw [not_frequently] at he
    rcases isolated_or q with h | ⟨s, rfl⟩
    · obtain ⟨n, h1, h2⟩ := (he.and (hlim.eventually (h.mem_nhds rfl))).exists
      exact (h1 h2).elim
    obtain ⟨θ, hθ, b, y, hy, hb, h⟩ := exists_subseq hlim he
    have hφ' := hφ.comp (hψ.comp hθ)
    replace h : ∀ n, p (ψ (θ n)) ∈ cone (s ++ [b n]) := by
      rcases h with h | h
      · exact h
      · refine fun n ↦ (shared_notMem_cone (a := b n) (t := t (ψ (θ n)) ++ [a (ψ (θ n))]) ?_).elim
        rw [← show p (ψ (θ n)) = _ from h n]
        exact hpt _
    by_cases hs : ∀ b ∈ s, b < d.val
    · by_cases hbd : ∃ᶠ n in atTop, d.val ≤ b n
      · refine hconst hφ' (c := nd s) (hbd.mono fun n hn ↦ ?_)
        change u (φ (ψ (θ n))) = _
        rw [hut, exit_unique (ht _) hs (ha _) hn (hpt _) (h n)]
      · obtain ⟨N, hN⟩ := eventually_atTop.mp (not_frequently.mp hbd)
        have hshift : StrictMono fun n ↦ n + N := fun _ _ h ↦ Nat.add_lt_add_right h N
        refine ⟨nd s, Or.inl (Or.inr hq), _, hφ'.comp hshift,
          tendsto_of_mem_cone hy (hb.comp hshift.tendsto_atTop) fun n ↦ ?_⟩
        change u (φ (ψ (θ (n + N)))) ∈ _
        rw [hut]
        refine nd_mem_cone.mpr (prefix_exit (fun c hc ↦ ?_) (ha _) (h (n + N)) (hpt _))
        rcases List.mem_append.mp hc with hc | hc
        · exact hs c hc
        · rw [List.mem_singleton.mp hc]
          exact not_le.mp (hN _ (Nat.le_add_left _ _))
    · obtain ⟨c, -, hc⟩ | ⟨s', hs', c, hc, hsc⟩ := exit d (p := nd s) (fun h ↦ by cases h)
        fun h ↦ hs (below_nd.mp h)
      · cases hc
      refine hconst hφ' (c := nd s') (.of_forall fun n ↦ ?_)
      change u (φ (ψ (θ n))) = _
      rw [hut, exit_unique (ht _) hs' (ha _) hc (hpt _)
        (cone_mono (nd_mem_cone.mp hsc) (mem_cone_append.mp (h n)).1)]
  have hcl : IsClosed (K₀ ∪ Q) := by
    refine IsSeqClosed.isClosed fun u x hu hx ↦ ?_
    obtain ⟨y, hy, φ, hφ, h⟩ := hseq hu
    exact UniqueSequentialLimitsSpace.eq_of_tendsto h (hx.comp hφ.tendsto_atTop) ▸ hy
  exact ⟨_, hcl.isLindelof.isCompact hseq.isCountablyCompact,
    (subset_insert _ _).trans subset_union_left, Or.inl (mem_insert _ _),
    fun p hp t ht a ha h ↦ Or.inr ⟨p, hp, t, ht, a, ha, h, rfl⟩⟩

/-! ### Branches that lie in no compact set -/

private theorem exists_escaping {C : Set I} (hC : IsClub C) (hCl : ∀ a ∈ C, IsSuccLimit a) :
    ∃ d : ℕ → LimitStage, (∀ n, (d n).val ∈ C) ∧
      ∀ K : Set Space, IsCompact K → ∃ n, base (.branch (d n)) ∉ K := by
  let S (t : List I) : Set I := {a | ∃ h : a ∈ C, base (.branch ⟨a, hCl a h⟩) ∈ cone t}
  have hroot : IsStationary (S []) := by
    refine (hC.isStationary LadderTree.cof_ne).mono fun a ha ↦ ⟨ha, ?_⟩
    exact base_mem_cone.mpr fun i hi ↦ by simp at hi
  have hstep (t : List I) (ht : IsStationary (S t)) : ∃ a, IsStationary (S (t ++ [a])) := by
    by_contra! h
    choose D hD hdis using fun a ↦ not_isStationary_iff.mp (h a)
    obtain ⟨a, ⟨haC, ha⟩, haD⟩ := ht (IsClub.diag LadderTree.cof_ne hD)
    refine disjoint_left.mp (hdis (LadderTree.rung ⟨a, hCl a haC⟩ t.length)) ⟨haC, ?_⟩
      (haD _ (LadderTree.rung_lt ⟨a, hCl a haC⟩ t.length))
    exact mem_cone_append.mpr ⟨ha, rfl⟩
  choose! f hf using hstep
  obtain ⟨T, hT₀, hTs⟩ : ∃ T : ℕ → List I, T 0 = [] ∧ ∀ n, T (n + 1) = T n ++ [f (T n)] :=
    ⟨Nat.rec [] fun _ t ↦ t ++ [f t], rfl, fun _ ↦ rfl⟩
  have hT (n) : IsStationary (S (T n)) := by
    induction n with
    | zero => exact hT₀ ▸ hroot
    | succ n ih => exact hTs n ▸ hf _ ih
  have hlen (n) : (T n).length = n := by
    induction n with
    | zero => simp [hT₀]
    | succ n ih => simp [hTs, ih]
  have hanti : Antitone fun n ↦ cone (T n) :=
    antitone_nat_of_succ_le fun n ↦ cone_mono (hTs n ▸ List.prefix_append _ _)
  have hinj {d e : LimitStage} (hd : ∀ m, base (.branch d) ∈ cone (T m))
      (he : ∀ m, base (.branch e) ∈ cone (T m)) : d = e := by
    refine LadderTree.rung_injective (funext fun i ↦ ?_)
    have hi : i < (T (i + 1)).length := by rw [hlen]; exact Nat.lt_succ_self i
    exact Option.some.inj ((entry_of_mem (hd (i + 1)) hi).trans
      (entry_of_mem (he (i + 1)) hi).symm)
  have hex (n) : ∃ d : LimitStage, d.val ∈ C ∧ base (.branch d) ∈ cone (T n) ∧
      ∃ m, base (.branch d) ∉ cone (T m) := by
    by_cases h : ∃ e : LimitStage, ∀ m, base (.branch e) ∈ cone (T m)
    · obtain ⟨e, he⟩ := h
      obtain ⟨a, ⟨haC, ha⟩, hae⟩ := hT n (isClub_Ioi e.val)
      refine ⟨⟨a, hCl a haC⟩, haC, ha, not_forall.mp fun hm ↦ ?_⟩
      exact (mem_Ioi.mp hae).ne' (congrArg Subtype.val (hinj hm he))
    · obtain ⟨a, haC, ha⟩ := (hT n).nonempty
      exact ⟨⟨a, hCl a haC⟩, haC, ha, not_forall.mp (not_exists.mp h _)⟩
  choose d hdC hdT hdm using hex
  refine ⟨d, hdC, fun K hK ↦ ?_⟩
  by_contra! h
  obtain ⟨p, -, φ, hφ, hlim⟩ := isSeqCompact hK h
  have hp (m) : p ∈ cone (T m) := (isClosed_cone _).mem_of_tendsto hlim (by
    filter_upwards [eventually_ge_atTop m] with n hn
    exact hanti (hn.trans (hφ.id_le n)) (hdT (φ n)))
  rcases isolated_or p with h' | ⟨s, rfl⟩
  · obtain ⟨n, hn⟩ := (hlim.eventually (h'.mem_nhds rfl)).exists
    obtain ⟨m, hm⟩ := hdm (φ n)
    exact hm ((show base (.branch (d (φ n))) = p from hn) ▸ hp m)
  · have := (nd_mem_cone.mp (hp (s.length + 1))).length_le
    rw [hlen] at this
    exact (Nat.lt_succ_self _).not_ge this

/-- Every k-cover has a countable k-subcover. -/
instance kLindelof : CountableSubcover .compact Space := by
  classical
  refine ⟨fun 𝒰 h𝒰 ↦ ?_⟩
  obtain ⟨U₀, hU₀⟩ := h𝒰.1
  have hex (G : Finset Name) : ∃ V ∈ 𝒰, (∃ V' ∈ 𝒰, ∀ q ∈ G, carrier q ⊆ V') →
      ∀ q ∈ G, carrier q ⊆ V := by
    by_cases h : ∃ V' ∈ 𝒰, ∀ q ∈ G, carrier q ⊆ V'
    · obtain ⟨V, hV, h⟩ := h
      exact ⟨V, hV, fun _ ↦ h⟩
    · exact ⟨U₀, hU₀, fun h' ↦ (h h').elim⟩
  choose V hV hVG using hex
  have hbound (a : I) : ∃ b, ∀ G : Finset Name, (∀ q ∈ G, NameBelow a q) →
      ∀ t : List I, (∀ c ∈ t, c < a) → nd t ∈ V G →
        missed (V G) t ∪ absent (V G) ⊆ Iio b := by
    have hc : {G : Finset Name | ∀ q ∈ G, NameBelow a q}.Countable := by
      refine ((countable_ofPred_finite_subset (countable_names a)).preimage
        Finset.coe_injective).mono fun G hG ↦ ?_
      exact And.intro G.finite_toSet hG
    obtain ⟨b, hb⟩ := exists_bound_of_countable (hc.biUnion fun G _ ↦
      (LadderTree.countable_lists a).biUnion fun t _ ↦
        (countable_iUnion fun h : nd t ∈ V G ↦
          ((h𝒰.2.1 _ (hV G) t h).1.union (h𝒰.2.1 _ (hV G) t h).2).countable))
    refine ⟨b, fun G hG t ht h ↦ Subset.trans ?_ hb⟩
    exact Subset.trans (subset_iUnion_of_subset h Subset.rfl)
      (Subset.trans (subset_biUnion_of_mem (u := fun t ↦ ⋃ _ : nd t ∈ V G,
        missed (V G) t ∪ absent (V G)) ht)
        (subset_biUnion_of_mem (u := fun G ↦ ⋃ t ∈ {t : List I | ∀ b ∈ t, b < a},
          ⋃ _ : nd t ∈ V G, missed (V G) t ∪ absent (V G)) hG))
  choose f hf using hbound
  obtain ⟨d, hdC, hd⟩ := exists_escaping (isClub_limitStages.inter LadderTree.cof_ne
    (IsClub.diag LadderTree.cof_ne fun a ↦ isClub_Ioi (f a))) fun a ha ↦ ha.1
  refine ⟨⋃ n, V '' {G | ∀ q ∈ G, NameBelow (d n).val q}, ?_, countable_iUnion fun n ↦ ?_,
    fun K hK ↦ ?_⟩
  · refine iUnion_subset fun n ↦ ?_
    rintro _ ⟨G, _, rfl⟩
    exact hV G
  · refine Countable.image (((countable_ofPred_finite_subset (countable_names (d n).val)).preimage
      Finset.coe_injective).mono fun G hG ↦ ?_) V
    exact And.intro G.finite_toSet hG
  obtain ⟨n, hn⟩ := hd K hK
  obtain ⟨K', hK', hKK', hr, hexit⟩ := exists_hull (d n) (show IsCompact K from hK)
  obtain ⟨W, hW, hKW⟩ := h𝒰.2.2.2 K' hK'
  obtain ⟨G, hG, hcov⟩ := exists_names (d n).val hK' (h𝒰.2.1 W hW) hKW
  have hGV := hVG G ⟨W, hW, fun q hq ↦ (hG q hq).2⟩
  have hin {p : Space} (hp : p ∈ K') (hb : Below (d n).val p) : p ∈ V G := by
    obtain ⟨q, hq, hpq⟩ := hcov p hp hb
    exact hGV q hq hpq
  have hbad (t : List I) (ht : ∀ b ∈ t, b < (d n).val) (h : nd t ∈ V G) :
      missed (V G) t ∪ absent (V G) ⊆ Iio (d n).val := by
    obtain ⟨a, ha, hGa⟩ := exists_bound_names (d n).property G fun q hq ↦ (hG q hq).1
    obtain ⟨b, hb, htb⟩ := LadderTree.list_bound (d n).property t ht
    have hab := max_lt ha hb
    exact (hf (max a b) G (fun q hq ↦ (hGa q hq).mono (le_max_left _ _)) t
      (fun c hc ↦ (htb c hc).trans_le (le_max_right _ _)) h).trans
        (Iio_subset_Iio (le_of_lt ((hdC n).2 _ hab)))
  refine ⟨V G, mem_iUnion.mpr ⟨n, G, fun q hq ↦ (hG q hq).1, rfl⟩, fun p hp ↦ ?_⟩
  by_cases hb : Below (d n).val p
  · exact hin (hKK' hp) hb
  rcases exit (d n) (fun h ↦ hn (h ▸ hp)) hb with ⟨a, ha, rfl⟩ | ⟨t, ht, a, ha, hpt⟩
  · by_contra h
    exact (hbad [] (by simp) (hin hr (below_nd.mpr (by simp))) (Or.inr h)).not_ge ha
  · by_contra h
    refine (hbad t ht (hin (hexit p hp t ht a ha hpt) (below_nd.mpr ht))
      (Or.inl fun h' ↦ h (h' hpt))).not_ge ha

end TopologyByExample.BernsteinLadderTree
