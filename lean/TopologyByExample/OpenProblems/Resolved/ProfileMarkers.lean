/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.FilterSpace
public import TopologyByExample.OpenProblems.QagtPartQ1
public import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Tactic

/-!
# Row limits and averages of column limits

We use Deklan Webster's `FilterSpace`. The layout of the filters and the proof of `System.adm`
adapt their `LinkedRows`, written by Claude Opus 5.6 (Anthropic's AI model) under their direction.
A row converges along a filter containing all co-countable sets. Each column converges along a
specified free ultrafilter. We include as additional points the averages of column limits over
countably many ordinary columns. Their set is ω-bounded. Together with the row limits these points
form a C-compact set.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.MarkerRows

open FilterSpace QagtPartQ1

@[expose] public section

/-- A choice of row filter and column ultrafilters. -/
structure System (I : Type) where
  /-- The ordinary columns. -/
  ord : Set I
  /-- The ultrafilter giving the endpoint of each column. -/
  p : I → Ultrafilter ℕ
  free : ∀ i, (p i : Filter ℕ) ≤ cofinite
  /-- The filter defining the limit in each row. -/
  L : ℕ → Filter I
  proper : ∀ n, NeBot (L n)
  avoid : ∀ n, ∀ S : Set I, S.Countable → Sᶜ ∈ L n
  many : ∀ A : Set ℕ, A.Infinite → ∀ S : ℕ → Set I, (∀ n, S n ∈ L n) →
    ∃ i, (∀ n, i ∈ S n) ∧ i ∈ ord ∧ A ∈ p i

namespace System

variable {I : Type} (M : System I)

/-- Ordinary endpoints are supported by countably many ordinary columns. -/
def Ordinary (u : Ultrafilter I) : Prop := ∃ T ∈ u, T.Countable ∧ T ⊆ M.ord

/-- Each column has an endpoint, and we take averages over ordinary columns. -/
abbrev Endpt := {u : Ultrafilter I // M.Ordinary u ∨ ∃ i, u = pure i}

/-- Each endpoint concentrates on a countable set of columns. -/
theorem support (u : M.Endpt) : ∃ T ∈ u.val, T.Countable := by
  rcases u.property with ⟨T, h, hc, -⟩ | ⟨i, h⟩
  · exact ⟨T, h, hc⟩
  · exact ⟨{i}, by simp [h], countable_singleton _⟩

/-- The row ultrafilter of an endpoint. -/
def avg (u : Ultrafilter I) := u.bind M.p

/-- Lift an endpoint to an ultrafilter on isolated points. -/
def lift (u : Ultrafilter I) := u.bind fun i ↦ (M.p i).map (fun n ↦ (i, n))

/-- The family of filters. -/
def filt : ℕ ⊕ M.Endpt → Filter (I × ℕ)
  | .inl n => (M.L n).map (fun i ↦ (i, n))
  | .inr u => M.lift u.val

/-- Each row concentrates on itself. -/
theorem same (n : ℕ) : {z | z.2 = n} ∈ M.filt (.inl n) :=
  mem_map.mpr (univ_mem' fun _ ↦ rfl)

/-- The row projection of each endpoint tends to infinity. -/
theorem high (u : Ultrafilter I) : Tendsto Prod.snd (M.lift u : Filter (I × ℕ)) atTop := by
  intro S hS
  change {i | S ∈ M.p i} ∈ u
  exact univ_mem' fun i ↦ M.free i (by rwa [Nat.cofinite_eq_atTop])

/-- Membership of cylinders in the ultrafilter of an endpoint. -/
theorem fst_mem (u : Ultrafilter I) (T : Set I) :
    Prod.fst ⁻¹' T ∈ M.lift u ↔ T ∈ u := by
  change {i | {n : ℕ | i ∈ T} ∈ M.p i} ∈ u ↔ T ∈ u
  suffices {i | {n : ℕ | i ∈ T} ∈ M.p i} = T by rw [this]
  ext i
  exact ⟨fun h ↦ (Ultrafilter.nonempty_of_mem h).choose_spec, fun h ↦ univ_mem' fun _ ↦ h⟩

/-- A set supported on countably many columns is decided by every filter. -/
theorem good {E : Set (I × ℕ)} {T : Set I} (hc : T.Countable)
    (he : E ⊆ Prod.fst ⁻¹' T) : Good M.filt E := by
  rintro (n | u)
  · right
    apply mem_map.mpr
    exact Filter.mem_of_superset (M.avoid n _ hc) fun i hi h ↦ hi (he h)
  · exact (M.lift u.val).mem_or_compl_mem E

/-- Distinct ultrafilters have disjoint supports. -/
theorem separate {J : Type} {u v : Ultrafilter J} (h : u ≠ v) :
    ∃ A ∈ u, Aᶜ ∈ v := by
  by_contra! hn
  exact h (Ultrafilter.eq_of_le fun A hA ↦
    (u.mem_or_compl_mem _).resolve_right fun ha ↦ hn _ ha (by simpa using hA))

/-- The row and endpoint filters yield a Tychonoff space. -/
theorem adm : Admissible M.filt where
  neBot := by
    rintro (n | u)
    · have h := M.proper n
      exact map_neBot
    · exact Ultrafilter.neBot _
  free := by
    rintro (n | u) p
    · apply mem_map.mpr
      exact mem_of_superset (M.avoid n _ (countable_singleton p.1)) fun i hi h ↦
        hi (congrArg Prod.fst (show (i, n) = p from h))
    · exact mem_of_superset ((M.high u.val).eventually_gt_atTop p.2) fun z hz h ↦
        hz.ne (congrArg Prod.snd (show z = p from h)).symm
  disj := by
    have h (n : ℕ) (u : M.Endpt) : Disjoint (M.filt (.inl n)) (M.filt (.inr u)) := by
      refine Filter.disjoint_iff.mpr ⟨_, M.same n, _, (M.high u.val).eventually_gt_atTop n,
        Set.disjoint_left.mpr ?_⟩
      exact fun z (hz : z.2 = n) (hn : n < z.2) ↦ hn.ne hz.symm
    rintro (n | u) (m | v) hne
    · refine Filter.disjoint_iff.mpr ⟨_, M.same n, _, M.same m, Set.disjoint_left.mpr ?_⟩
      exact fun z (hz : z.2 = n) he ↦ hne (congrArg Sum.inl (hz.symm.trans he))
    · exact h _ _
    · exact (h _ _).symm
    · obtain ⟨T, ht, ht'⟩ := separate (u := u.val) (v := v.val)
        fun he ↦ hne (congrArg Sum.inr (Subtype.ext he))
      exact Filter.disjoint_iff.mpr ⟨_, (M.fst_mem u.val T).mpr ht, _,
        (M.fst_mem v.val Tᶜ).mpr ht', disjoint_compl_right⟩
  good := by
    rintro (n | u) E he
    · refine ⟨_, inter_subset_left, ?_, inter_mem he (M.same n)⟩
      rintro (m | u)
      · by_cases h : m = n
        · subst m
          exact Or.inl (inter_mem he (M.same n))
        · exact Or.inr (mem_of_superset (M.same m)
            fun z (hz : z.2 = m) h' ↦ h (hz.symm.trans h'.2))
      · exact (M.lift u.val).mem_or_compl_mem _
    · obtain ⟨T, ht, hc⟩ := M.support u
      exact ⟨_, inter_subset_left, M.good hc inter_subset_right,
        inter_mem he ((M.fst_mem u.val T).mpr ht)⟩

/-- The space with row and column limits. -/
abbrev Space := Pts M.filt

/-- The point corresponding to row `n`. -/
abbrev row (n : ℕ) : M.Space := lim M.filt (.inl n)

/-- The point corresponding to the ultrafilter on columns `u`. -/
abbrev dest (u : M.Endpt) : M.Space := lim M.filt (.inr u)

/-- Column `i` converges to its principal endpoint. -/
theorem column_tendsto (i : I) :
    Tendsto (fun n ↦ pt M.filt (i, n)) (M.p i)
      (𝓝 (M.dest ⟨pure i, .inr ⟨i, rfl⟩⟩)) :=
  tendsto_map'_iff.mp (tendsto_pt _)

/-- Endpoints supported by countably many ordinary columns. -/
def ends : Set M.Space := {x | ∃ u : M.Endpt, M.Ordinary u.val ∧ x = M.dest u}

/-- The set of row limits and ordinary endpoints. -/
def B := range M.row ∪ M.ends

/-- Countably many ordinary endpoints are contained in a compact set of
ordinary endpoints. -/
theorem compact_ends {A : Set M.Space} (ha : A ⊆ M.ends) (hc : A.Countable) :
    ∃ K, IsCompact K ∧ A ⊆ K ∧ K ⊆ M.ends := by
  choose u hu he using fun a : A ↦ ha a.property
  choose T ht htc hto using fun a : A ↦ hu a
  have := hc.to_subtype
  let S := ⋃ a, T a
  have hs := countable_iUnion htc
  have ho : S ⊆ M.ord := iUnion_subset hto
  let U := {v : Ultrafilter I | S ∈ v}
  let e (v : U) : M.Endpt := ⟨v.val, .inl ⟨S, v.property, hs, ho⟩⟩
  have hh : Continuous (M.dest ∘ e) := by
    apply FilterSpace.isTopologicalBasis.continuous_iff.mpr
    rintro _ ⟨Q, -, rfl⟩
    exact (ultrafilter_isOpen_basic {i | {n | (i, n) ∈ Q} ∈ M.p i}).preimage
      continuous_subtypeVal
  have : CompactSpace U := isCompact_iff_compactSpace.mp (ultrafilter_isClosed_basic S).isCompact
  refine ⟨range (M.dest ∘ e), isCompact_range hh, ?_, ?_⟩
  · intro x hx
    let a : A := ⟨x, hx⟩
    exact ⟨⟨(u a).val, mem_of_superset (ht a) (subset_iUnion T a)⟩, (he a).symm⟩
  · rintro _ ⟨v, rfl⟩
    exact ⟨e v, ⟨_, v.property, hs, ho⟩, rfl⟩

/-- A continuous real function is approximated simultaneously on the rows. -/
theorem same_rows (f : C(M.Space, ℝ)) (n : ℕ) :
    ∀ᶠ i in M.L n, dist (f (pt M.filt (i, n))) (f (M.row n)) < 1 / ((n : ℝ) + 1) := by
  have h : Tendsto (fun i ↦ f (pt M.filt (i, n))) (M.L n) (𝓝 (f (M.row n))) :=
    tendsto_map'_iff.mp ((f.continuous.tendsto _).comp (tendsto_pt _))
  exact Metric.tendsto_nhds.mp h _ (by positivity)

/-- The row limits together with the ordinary endpoints are C-compact. -/
theorem ccompact : IsCCompactSubset M.B := by
  intro f
  apply IsCountablyCompact.isCompact
  apply isCountablyCompact_iff_infinite_subset_has_accPt.mpr
  intro T ht hi
  let g (n : ℕ) := f (M.row n)
  by_cases h : (T ∩ range g).Finite
  · have hb : T \ (T ∩ range g) ⊆ f '' M.ends := by
      intro r hr
      obtain ⟨x, hx, rfl⟩ := ht hr.1
      rcases hx with ⟨n, rfl⟩ | hx
      · exact (hr.2 ⟨hr.1, mem_range_self n⟩).elim
      exact ⟨x, hx, rfl⟩
    obtain ⟨D, hd, hc, hdi⟩ := (hi.sdiff h).exists_subset_countable_infinite
    choose y hy he using fun r : D ↦ hb (hd r.property)
    have := hc.to_subtype
    obtain ⟨K, hk, hsub, hk'⟩ := M.compact_ends (range_subset_iff.mpr hy) (countable_range y)
    obtain ⟨r, hr, ha⟩ := (hk.image f.continuous).isCountablyCompact.exists_accPt_of_infinite
      (fun z hz ↦ ⟨y ⟨z, hz⟩, hsub (mem_range_self _), he ⟨z, hz⟩⟩) hdi
    exact ⟨r, image_mono (hk'.trans subset_union_right) hr,
      ha.mono (principal_mono.mpr (hd.trans sdiff_subset))⟩
  obtain ⟨A, he, hinj⟩ := exists_image_eq_injOn_of_subset_range
    (show T ∩ range g ⊆ range g from inter_subset_right)
  have ha : A.Infinite := fun hf ↦ h (he ▸ hf.image g)
  obtain ⟨i, hi, ho, ha⟩ := M.many A ha _ (M.same_rows f)
  let u : M.Endpt := ⟨pure i, .inr ⟨i, rfl⟩⟩
  let c := f (M.dest u)
  have hlim : Tendsto g (M.p i) (𝓝 c) :=
    by
      have h := (f.continuous.tendsto _).comp (M.column_tendsto i)
      have hf : (M.p i : Filter ℕ) ≤ atTop := Nat.cofinite_eq_atTop ▸ M.free i
      refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
      obtain ⟨m, hm⟩ := exists_nat_one_div_lt (half_pos hε)
      filter_upwards [hf (eventually_ge_atTop m), Metric.tendsto_nhds.mp h _ (half_pos hε)]
        with n hn he
      have hs : dist (g n) (f (pt M.filt (i, n))) < ε / 2 := by
        rw [dist_comm]
        exact lt_trans (hi n) (lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity)
          (add_le_add_left (by exact_mod_cast hn) _)) hm)
      exact (dist_triangle _ _ _).trans_lt ((add_lt_add hs he).trans_eq (add_halves ε))
  have hsmall : (A ∩ g ⁻¹' {c}).Finite :=
    Set.Subsingleton.finite fun _ hx _ hy ↦ hinj hx.1 hy.1
      ((show g _ = c from hx.2).trans (show g _ = c from hy.2).symm)
  refine ⟨c, ⟨M.dest u, Or.inr ⟨u, ⟨{i}, by simp [u], countable_singleton _, by simpa⟩,
    rfl⟩, rfl⟩, accPt_iff_nhds.mpr ?_⟩
  intro V hv
  obtain ⟨n, ⟨hV, hn⟩, hne⟩ := Ultrafilter.nonempty_of_mem
    (inter_mem (inter_mem (hlim hv) ha) (M.free i hsmall.compl_mem_cofinite))
  have hm : g n ∈ T ∩ range g := he ▸ mem_image_of_mem g hn
  exact ⟨g n, ⟨hV, hm.1⟩, fun h ↦ hne ⟨hn, h⟩⟩

end System

end

end TopologyByExample.OpenProblems.Resolved.MarkerRows
