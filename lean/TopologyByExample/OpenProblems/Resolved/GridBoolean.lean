/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LocalBoolean
import Mathlib.SetTheory.Cardinal.Aleph
import Mathlib.Algebra.CharP.Two

/-!
# Locally paracompact quasitopological groups that are not normal

The isolated points are the points of a product `R × C` with `|R| = ℵ₁` and `|C| = ℵ₂`, and there
is one limit point for each row and one for each column. This space is neither normal nor
subparacompact. Its Boolean group is a Hausdorff quasitopological group that contains the space as a
closed subspace. A set of pairs is admissible if it is an orientation of a finite forest in the
complete bipartite graph, and it follows that the group has a base of clopen paracompact sets.

This answers TBE-OP-3552, TBE-OP-3921 and TBE-OP-4570, which come from *Topological Groups and
Related Structures* by Arhangel'skii and Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.GridBoolean

open LocallyConstantRefinement LocalBoolean LocalBoolean.Space
open scoped Cardinal

/-- The rows. -/
private abbrev R : Type := (Cardinal.aleph 1).ord.ToType

/-- The columns. -/
private abbrev C : Type := (Cardinal.aleph 2).ord.ToType

private abbrev D : Type := R × C

private abbrev A : Type := R ⊕ C

private def 𝓕 : A → Filter D
  | .inl r => map (fun c ↦ (r, c)) cofinite
  | .inr c => map (fun r ↦ (r, c)) cofinite

private def inc (d : D) : A → Prop
  | .inl r => d.1 = r
  | .inr c => d.2 = c

private noncomputable def bd (d : D) : A →₀ ZMod 2 :=
  Finsupp.single (.inl d.1) 1 + Finsupp.single (.inr d.2) 1

open Classical in
private theorem bd_apply (d : D) (a : A) : bd d a = if inc d a then 1 else 0 := by
  rcases a with r | c <;> simp [bd, inc, Finsupp.single_apply] <;> congr

private theorem bd_eq {d : D} {a b : A} (ha : inc d a) (hb : inc d b) (hab : a ≠ b) :
    Finsupp.single a (1 : ZMod 2) + Finsupp.single b 1 = bd d := by
  rcases a with r | c <;> rcases b with r' | c' <;> simp only [inc] at ha hb <;> subst ha <;>
    subst hb
  · exact (hab rfl).elim
  · rfl
  · exact add_comm _ _
  · exact (hab rfl).elim

private theorem exists_other (d : D) (a : A) (ha : inc d a) : ∃ b, inc d b ∧ b ≠ a := by
  rcases a with r | c
  · exact ⟨.inr d.2, rfl, Sum.inr_ne_inl⟩
  · exact ⟨.inl d.1, rfl, Sum.inl_ne_inr⟩

private theorem ne (a : A) (d : D) : ∀ᶠ d' in 𝓕 a, d' ≠ d := by
  rcases a with r | c
  · exact eventually_map.2 (mem_of_superset (finite_singleton d.2).compl_mem_cofinite
      fun c hc h ↦ hc (congrArg Prod.snd h))
  · exact eventually_map.2 (mem_of_superset (finite_singleton d.1).compl_mem_cofinite
      fun c hc h ↦ hc (congrArg Prod.fst h))

private theorem far (a : A) (E : Finset D) (N : Finset A) : ∀ᶠ d in 𝓕 a, ∀ b, inc d b → b ≠ a →
    b ∉ N ∧ ∀ s ∈ E, ¬ inc s b := by
  rcases a with r | c
  · have h1 : ∀ᶠ c : C in cofinite, (.inr c : A) ∉ N :=
      (N.finite_toSet.preimage Sum.inr_injective.injOn).compl_mem_cofinite
    have h2 : ∀ᶠ c : C in cofinite, c ∉ E.image Prod.snd :=
      (Finset.finite_toSet _).compl_mem_cofinite
    refine eventually_map.2 ?_
    filter_upwards [h1, h2] with c h1 h2 b hb hne
    rcases b with r' | c'
    · exact (hne (congrArg _ (show r = r' from hb).symm)).elim
    · obtain rfl : c = c' := hb
      exact ⟨h1, fun s hs h ↦ h2 (Finset.mem_image.2 ⟨s, hs, h⟩)⟩
  · have h1 : ∀ᶠ r : R in cofinite, (.inl r : A) ∉ N :=
      (N.finite_toSet.preimage Sum.inl_injective.injOn).compl_mem_cofinite
    have h2 : ∀ᶠ r : R in cofinite, r ∉ E.image Prod.fst :=
      (Finset.finite_toSet _).compl_mem_cofinite
    refine eventually_map.2 ?_
    filter_upwards [h1, h2] with r h1 h2 b hb hne
    rcases b with r' | c'
    · obtain rfl : r = r' := hb
      exact ⟨h1, fun s hs h ↦ h2 (Finset.mem_image.2 ⟨s, hs, h⟩)⟩
    · exact (hne (congrArg _ (show c = c' from hb).symm)).elim

private theorem inc_self (a : A) : ∀ᶠ d in 𝓕 a, inc d a := by
  rcases a with r | c <;> exact eventually_map.2 (Eventually.of_forall fun _ ↦ rfl)

open Classical in
/-- Orientations of finite forests. -/
private def P : Set (Finset (D × A)) :=
  {g | (∀ p ∈ g, inc p.1 p.2) ∧ InjOn Prod.fst (g : Set (D × A)) ∧
    ∀ T ⊆ g.image Prod.fst, ∑ d ∈ T, bd d = 0 → T = ∅}

open Classical in
private theorem insert_mem (g : Finset (D × A)) (hg : g ∈ P) (a : A) :
    ∀ᶠ d in 𝓕 a, insert (d, a) g ∈ P := by
  filter_upwards [inc_self a, far a (g.image Prod.fst) ∅,
    (Filter.eventually_all_finset (g.image Prod.fst)).2 fun d _ ↦ ne a d] with d h1 h2 h3
  have hd : d ∉ g.image Prod.fst := fun h ↦ h3 d h rfl
  refine ⟨fun p hp ↦ ?_, ?_, fun T hT hs ↦ ?_⟩
  · rcases Finset.mem_insert.1 hp with rfl | hp
    · exact h1
    · exact hg.1 p hp
  · rw [Finset.coe_insert]
    refine (injOn_insert fun h ↦ hd (Finset.mem_image_of_mem Prod.fst h)).2 ⟨hg.2.1, ?_⟩
    rintro ⟨p, hp, hpd⟩
    exact hd (Finset.mem_image.2 ⟨p, hp, hpd⟩)
  · rw [Finset.image_insert] at hT
    by_cases hdT : d ∈ T
    · obtain ⟨b, hb, hba⟩ := exists_other d a h1
      have h4 := congrArg (fun u : A →₀ ZMod 2 ↦ u b) hs
      simp only [Finsupp.finsetSum_apply, bd_apply, Finsupp.zero_apply] at h4
      rw [Finset.sum_eq_single_of_mem d hdT, ite_eq_left hb] at h4
      · exact (one_ne_zero h4).elim
      · intro s hsT hsd
        exact ite_eq_right ((h2 b hb hba).2 s ((Finset.mem_insert.1 (hT hsT)).resolve_left hsd))
    · exact hg.2.2 T (fun s hs ↦ (Finset.mem_insert.1 (hT hs)).resolve_left
        fun h ↦ hdT ((show s = d from h) ▸ hs)) hs

/-- The combinatorial data of the grid. -/
private def S : Data 𝓕 where
  inc := inc
  P := P
  ne := ne
  inc_self := inc_self
  far := far
  empty_mem := ⟨by simp, by simp, by simp⟩
  mono g hg h hh := ⟨fun p hp ↦ hg.1 p (hh hp), hg.2.1.mono (Finset.coe_subset.2 hh),
    fun T hT ↦ hg.2.2 T (hT.trans (Finset.image_subset_image hh))⟩
  inc_of_mem g hg := hg.1
  fst_inj g hg := hg.2.1
  insert_mem g hg a := by
    filter_upwards [insert_mem g hg a] with d hd
    convert hd
  uniq E α β hα' hβ' hs := by
    classical
    have hα : E.image (fun d ↦ (d, α d)) ∈ P := by convert hα'
    have hβ : E.image (fun d ↦ (d, β d)) ∈ P := by convert hβ'
    have h1 : ∀ d ∈ E, inc d (α d) := fun d hd ↦ hα.1 (d, α d) (Finset.mem_image_of_mem _ hd)
    have h2 : ∀ d ∈ E, inc d (β d) := fun d hd ↦ hβ.1 (d, β d) (Finset.mem_image_of_mem _ hd)
    have h3 := hα.2.2 (E.filter fun d ↦ α d ≠ β d) (fun d hd ↦ Finset.mem_image.2
      ⟨(d, α d), Finset.mem_image_of_mem _ (Finset.mem_filter.1 hd).1, rfl⟩) (by
        rw [← hs, Finset.sum_filter]
        refine Finset.sum_congr rfl fun d hd ↦ ?_
        split_ifs with h
        · exact (bd_eq (h1 d hd) (h2 d hd) h).symm
        · rw [not_not.1 h]
          ext a
          exact (CharTwo.add_self_eq_zero _).symm)
    intro d hd
    by_contra h
    exact Finset.notMem_empty d (h3 ▸ Finset.mem_filter.2 ⟨hd, h⟩)

private theorem finite_of_eventually {a : A} {p : D → Prop} (h : ∀ᶠ d in 𝓕 a, p d) :
    {d | inc d a ∧ ¬ p d}.Finite := by
  rcases a with r | c
  · refine (Set.Finite.image (fun c ↦ (r, c)) (show {c | ¬ p (r, c)}.Finite from h)).subset ?_
    rintro ⟨r', c⟩ ⟨h1, h2⟩
    obtain rfl : r' = r := h1
    exact ⟨c, h2, rfl⟩
  · refine (Set.Finite.image (fun r ↦ (r, c)) (show {r | ¬ p (r, c)}.Finite from h)).subset ?_
    rintro ⟨r, c'⟩ ⟨h1, h2⟩
    obtain rfl : c' = c := h1
    exact ⟨r, h2, rfl⟩

private theorem mk_R : #R = Cardinal.aleph 1 := by simp

private theorem mk_C : #C = Cardinal.aleph 2 := by simp

private theorem uncountable_R : Uncountable R := by
  rw [← Cardinal.aleph0_lt_mk_iff, mk_R]
  exact Cardinal.aleph0_lt_aleph_one

private theorem mk_lt : #R < #C := by
  rw [mk_R, mk_C]
  exact Cardinal.aleph_lt_aleph.2 one_lt_two

private theorem uncountable_C : Uncountable C := by
  rw [← Cardinal.aleph0_lt_mk_iff]
  exact (Cardinal.aleph0_lt_mk_iff.2 uncountable_R).trans mk_lt

private theorem isClosed_lims (T : Set A) : IsClosed (lim '' T : Set (Space 𝓕)) :=
  ⟨Space.isOpen_iff.2 fun _ _ ↦ Eventually.of_forall fun _ ⟨_, _, h⟩ ↦ pt_ne_lim h.symm⟩

private theorem not_normal : ¬ NormalSpace (Space 𝓕) := by
  intro _
  have := uncountable_R
  have := uncountable_C
  obtain ⟨U, V, hU, hV, hRU, hCV, hd⟩ := normal_separation (isClosed_lims (range Sum.inl))
    (isClosed_lims (range Sum.inr)) (by
      rw [disjoint_image_iff lim_injective]
      exact isCompl_range_inl_range_inr.disjoint)
  let f := Infinite.natEmbedding R
  have h1 : (⋃ n, {c | (pt (f n, c) : Space 𝓕) ∉ U}).Countable := countable_iUnion fun n ↦
    Finite.countable (Space.isOpen_iff.1 hU (.inl (f n)) (hRU ⟨_, ⟨f n, rfl⟩, rfl⟩))
  obtain ⟨c, hc⟩ : ∃ c, c ∉ ⋃ n, {c | (pt (f n, c) : Space 𝓕) ∉ U} := by
    by_contra! h
    exact not_countable_univ (h1.mono fun c _ ↦ h c)
  have h2 : {r | (pt (r, c) : Space 𝓕) ∉ V}.Finite :=
    Space.isOpen_iff.1 hV (.inr c) (hCV ⟨_, ⟨c, rfl⟩, rfl⟩)
  refine infinite_range_of_injective f.injective (h2.subset ?_)
  rintro _ ⟨n, rfl⟩ hV'
  exact disjoint_left.1 hd (not_not.1 fun h ↦ hc (mem_iUnion.2 ⟨n, h⟩)) hV'

private theorem not_subparacompact : ¬ SigmaDiscreteClosedRefinable (Space 𝓕) := by
  intro h
  have := uncountable_R
  let N : A → Set (Space 𝓕) := fun a ↦ {x | x = lim a ∨ ∃ d, x = pt d ∧ inc d a}
  obtain ⟨ι, F, hF, hc⟩ := h (range N) (by
    rintro _ ⟨a, rfl⟩
    exact (S.isClopen_lim a).isOpen) (eq_univ_of_forall (Space.forall_iff.2
      ⟨fun d ↦ ⟨_, ⟨.inl d.1, rfl⟩, Or.inr ⟨d, rfl, rfl⟩⟩, fun a ↦ ⟨_, ⟨a, rfl⟩, Or.inl rfl⟩⟩))
  -- the members that have at most one point on the line of `a`
  let Thin : ∀ n, ι n → A → Prop := fun n i a ↦
    ∀ s s', inc s a → inc s' a → pt s ∈ F n i → pt s' ∈ F n i → s = s'
  let M : A → Set D := fun a ↦ {d | inc d a ∧ ∃ n i, Thin n i a ∧ pt d ∈ F n i}
  have hM : ∀ a, (M a).Countable := fun a ↦ by
    have : M a ⊆ ⋃ n, {d | inc d a ∧ ∃ i, Thin n i a ∧ pt d ∈ F n i} := fun d hd ↦ by
      obtain ⟨h1, n, h2⟩ := hd
      exact mem_iUnion.2 ⟨n, h1, h2⟩
    refine Countable.mono this (countable_iUnion fun n ↦ Finite.countable ?_)
    obtain ⟨W, hW, haW, hW1⟩ := (hF n).1 (lim a)
    have h1 := finite_of_eventually (Space.isOpen_iff.1 hW a haW)
    have h2 : {d | inc d a ∧ pt d ∈ W ∧ ∃ i, Thin n i a ∧ pt d ∈ F n i}.Subsingleton := by
      rintro s ⟨hs, hsW, i, hi, hsi⟩ s' ⟨hs', hsW', j, -, hsj⟩
      obtain rfl := hW1 i j ⟨_, hsW, hsi⟩ ⟨_, hsW', hsj⟩
      exact hi s s' hs hs' hsi hsj
    refine (h1.union h2.finite).subset fun d ⟨hd, hd'⟩ ↦ ?_
    by_cases hdW : (pt d : Space 𝓕) ∈ W
    · exact Or.inr ⟨hd, hdW, hd'⟩
    · exact Or.inl ⟨hd, hdW⟩
  have hcov : ∀ d : D, d ∈ M (.inl d.1) ∨ d ∈ M (.inr d.2) := fun d ↦ by
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hc.symm ▸ mem_univ (pt d))
    obtain ⟨i, hi⟩ := mem_iUnion.1 hn
    obtain ⟨_, ⟨a, rfl⟩, ha⟩ := ((hF n).2 i).2
    have hinc : ∀ s, pt s ∈ F n i → inc s a := fun s hs ↦ by
      rcases ha hs with h | ⟨d', h, h'⟩
      · exact (pt_ne_lim h).elim
      · exact pt_injective h ▸ h'
    rcases a with r | c
    · refine Or.inr ⟨rfl, n, i, fun s s' h1 h2 h3 h4 ↦ Prod.ext ?_ ?_, hi⟩
      · exact (hinc s h3).trans (hinc s' h4).symm
      · exact (show s.2 = d.2 from h1).trans (show s'.2 = d.2 from h2).symm
    · refine Or.inl ⟨rfl, n, i, fun s s' h1 h2 h3 h4 ↦ Prod.ext ?_ ?_, hi⟩
      · exact (show s.1 = d.1 from h1).trans (show s'.1 = d.1 from h2).symm
      · exact (hinc s h3).trans (hinc s' h4).symm
  obtain ⟨c, hc'⟩ : ∃ c : C, ∀ r : R, (r, c) ∉ M (.inl r) := by
    by_contra! hcon
    have h1 : (univ : Set C) ⊆ ⋃ r : R, Prod.snd '' M (.inl r) := fun c _ ↦ by
      obtain ⟨r, hr⟩ := hcon c
      exact mem_iUnion.2 ⟨r, (r, c), hr, rfl⟩
    have h2 : #C ≤ #R := by
      rw [← Cardinal.mk_univ]
      refine (Cardinal.mk_le_mk_of_subset h1).trans ((Cardinal.mk_iUnion_le _).trans ?_)
      have h3 : Cardinal.aleph0 ≤ #R := Cardinal.aleph0_le_mk _
      refine (mul_le_mul' le_rfl (ciSup_le' fun r ↦
        (Cardinal.le_aleph0_iff_set_countable.2 ((hM _).image _)).trans h3)).trans ?_
      exact (Cardinal.mul_eq_self h3).le
    exact h2.not_gt mk_lt
  have h1 : (univ : Set R) ⊆ Prod.fst '' M (.inr c) := fun r _ ↦
    ⟨(r, c), (hcov (r, c)).resolve_left (hc' r), rfl⟩
  exact not_countable_univ (((hM (.inr c)).image Prod.fst).mono h1)

private theorem emb : IsClosedEmbedding (e : Space 𝓕 → Multiplicative (B (Space 𝓕))) :=
  S.isClosedEmbedding

private theorem t2 : T2Space (Multiplicative (B (Space 𝓕))) := S.t2Space

/-- There is a Hausdorff quasitopological group in which each point has a neighbourhood with
paracompact closure, and which is not paracompact. -/
public theorem op3552 :
    ¬ ArhangelskiiTkachenkoGroups1.At323LocallyParacompactQuasiGroupParacompact := by
  intro h
  have := t2
  have h0 := h (Multiplicative (B (Space 𝓕))) quasi t2 fun x ↦ by
    obtain ⟨U, h1, h2, h3⟩ := S.exists_nhd x
    exact ⟨U, h1, h2, h3.paracompactSpace⟩
  have h1 : NormalSpace (Multiplicative (B (Space 𝓕))) := inferInstance
  exact not_normal (IsClosedEmbedding.normalSpace (Y := Multiplicative (B (Space 𝓕))) emb)

/-- There is a Hausdorff quasitopological group in which each point has a neighbourhood with
normal closure, and which is not normal. -/
public theorem op3921 : ¬ ArhangelskiiTkachenkoGroups1.At324LocallyNormalQuasiGroupNormal := by
  intro h
  have := t2
  have h0 := h (Multiplicative (B (Space 𝓕))) quasi t2 fun x ↦ by
    obtain ⟨U, h1, h2, h3⟩ := S.exists_nhd x
    have : ParacompactSpace (closure U : Set (Multiplicative (B (Space 𝓕)))) := h3.paracompactSpace
    exact ⟨U, h1, h2, inferInstance⟩
  exact not_normal (IsClosedEmbedding.normalSpace (Y := Multiplicative (B (Space 𝓕))) emb)

/-- There is a Hausdorff quasitopological group in which each point has a neighbourhood with
subparacompact closure, and which is not subparacompact. -/
public theorem op4570 :
    ¬ ArhangelskiiTkachenkoGroups1.At325LocallySubparacompactQuasiGroupSubparacompact := by
  intro h
  have h1 := h (Multiplicative (B (Space 𝓕))) quasi t2 fun x ↦ by
    obtain ⟨U, h1, h2, h3⟩ := S.exists_nhd x
    exact ⟨U, h1, h2, h3.sigmaDiscreteClosedRefinable⟩
  exact not_subparacompact (sigmaDiscreteClosedRefinable_of_isClosedEmbedding h1 emb)

end TopologyByExample.OpenProblems.Resolved.GridBoolean
