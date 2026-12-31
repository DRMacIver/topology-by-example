/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProfileMarkers
import Mathlib.Tactic

/-!
# Links between two systems of columns

The function `f`, the analysis of its limits and the final product argument adapt Deklan Webster's
`LinkedLimits` and `LinkedProducts`, written by Claude Opus 5.6 (Anthropic's AI model) under their
direction. A pair of columns can be linked only when the first column is auxiliary. Whenever the
endpoint filters have the same projection to the rows, the columns are linked almost everywhere in
the product filter. Consequently the diagonal values tending to zero give a continuous function on
the whole product, with no zeros in the product of the two C-compact sets.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.MarkerRows

open FilterSpace QagtPartQ1

variable {I J : Type}

/-- The relation linking an auxiliary column to points in the second space.
The last conditions control products involving one or two row filters. -/
public structure Links (M : System I) (N : System J) where
  /-- Rows marked in the first space for each column. -/
  C : I → Set ℕ
  /-- The linked points of the second space for each column. -/
  R : I → Set (J × ℕ)
  ord : ∀ i ∈ M.ord, R i = ∅
  apart : ∀ u : M.Endpt, M.Ordinary u.val → ∀ v : N.Endpt, M.avg u.val ≠ N.avg v.val
  link : ∀ i (v : N.Endpt), M.p i = N.avg v.val → C i ∈ M.p i ∧ R i ∈ N.lift v.val
  small : ∀ i m, {j | (j, m) ∉ R i} ∈ N.L m
  sparse : ∀ T : Set J, T.Countable → ∀ n,
    {i | ∀ j ∈ T, ∀ m, (j, m) ∉ R i} ∈ M.L n
  avoid : ∀ n m, n ≠ m → ∃ U ∈ M.L n, ∃ V ∈ N.L m,
    ∀ i ∈ U, ∀ j ∈ V, n ∈ C i → (j, m) ∉ R i

namespace Links

variable {M : System I} {N : System J} (L : Links M N)

private abbrev Pair (I J : Type) := (I × ℕ) × (J × ℕ)

private def edge (z : Pair I J) : Prop :=
  z.1.2 ∈ L.C z.1.1 ∧ z.2 ∈ L.R z.1.1

private noncomputable def f (z : Pair I J) : ℝ := by
  classical
  exact if z.1.2 = z.2.2 ∨ L.edge z then
    1 / ((min z.1.2 z.2.2 : ℕ) + 1 : ℝ) else 1

private theorem trace (x : M.Space) :
    (∃ S : Set I, S.Countable ∧ Prod.fst ⁻¹' S ∈ tr x) ∨
    ∃ n, x = M.row n := by
  rcases x with ⟨i, n⟩ | n | u
  · exact Or.inl ⟨{i}, countable_singleton _, show i ∈ ({i} : Set I) from rfl⟩
  · exact Or.inr ⟨n, rfl⟩
  obtain ⟨T, ht, hc⟩ := M.support u
  exact Or.inl ⟨T, hc, (M.fst_mem _ _).mpr ht⟩

private theorem row (n : ℕ) (y : N.Space) :
    ∀ᶠ z in tr (M.row n) ×ˢ tr y, L.edge z → z.1.2 = z.2.2 := by
  rcases trace y with ⟨T, hc, ht⟩ | ⟨m, rfl⟩
  · have h : ∀ᶠ z in tr (M.row n), ∀ j ∈ T, ∀ m, (j, m) ∉ L.R z.1 := L.sparse _ hc _
    exact (h.prod_mk ht).mono fun z hz he ↦ (hz.1 _ hz.2 _ he.2).elim
  by_cases he : n = m
  · subst m
    have hz : ∀ᶠ z in tr (M.row n), z.2 = n := M.same n
    exact (hz.prod_mk (N.same n)).mono fun z ⟨hz, hw⟩ _ ↦
      (show z.1.2 = n from hz).trans (show z.2.2 = n from hw).symm
  obtain ⟨U, hu, V, hv, hs⟩ := L.avoid n m he
  have h1 : ∀ᶠ z in tr (M.row n), z.1 ∈ U ∧ z.2 = n := by
    apply mem_map.mpr
    exact mem_of_superset hu fun i hi ↦ ⟨hi, rfl⟩
  have h2 : ∀ᶠ z in tr (N.row m), z.1 ∈ V ∧ z.2 = m := by
    apply mem_map.mpr
    exact mem_of_superset hv fun i hi ↦ ⟨hi, rfl⟩
  filter_upwards [h1.prod_mk h2] with z hz
  rcases z with ⟨⟨i, _⟩, j, _⟩
  obtain ⟨⟨hi, rfl⟩, hj, rfl⟩ := hz
  exact fun h ↦ (hs _ hi _ hj h.1 h.2).elim

private theorem no_edge (u : M.Endpt) (hu : M.Ordinary u.val) (y : N.Space) :
    ∀ᶠ z in tr (M.dest u) ×ˢ tr y, ¬ L.edge z := by
  obtain ⟨T, ht, -, ho⟩ := hu
  have h : ∀ᶠ z in tr (M.dest u), z.1 ∈ T := (M.fst_mem u.val _).mpr ht
  filter_upwards [h.prod_mk (Eventually.of_forall (p := fun _ ↦ True) fun _ ↦ trivial)]
    with z hz he
  exact (Set.notMem_empty _) (L.ord _ (ho hz.1) ▸ he.2)

private theorem fixed (x : M.Space) (y : N.Space) (i : I)
    (h : ∀ᶠ z in tr x, z.1 = i)
    (h' : Prod.snd ⁻¹' L.C i ∈ tr x ∨ (Prod.snd ⁻¹' L.C i)ᶜ ∈ tr x) :
    (∀ᶠ z in tr x ×ˢ tr y, L.edge z → z.1.2 = z.2.2) ∨
    (∀ᶠ z in tr x ×ˢ tr y, L.edge z) := by
  have hd : L.R i ∈ tr y ∨ (L.R i)ᶜ ∈ tr y := by
    rcases y with z | m | v
    · exact em (z ∈ L.R i)
    · exact Or.inr (L.small i m)
    · exact (N.lift v.val).mem_or_compl_mem _
  rcases hd with hd | hd
  · rcases h' with h' | h'
    · right
      filter_upwards [(h.and h').prod_mk hd] with z hz
      unfold edge
      rw [hz.1.1]
      exact ⟨hz.1.2, hz.2⟩
    left
    filter_upwards [(h.and h').prod_mk hd] with z hz he
    unfold edge at he
    rw [hz.1.1] at he
    exact (hz.1.2 he.1).elim
  left
  filter_upwards [h.prod_mk hd] with z hz he
  unfold edge at he
  rw [hz.1] at he
  exact (hz.2 he.2).elim

private theorem edge_cases (x : M.Space) (y : N.Space) :
    (∀ᶠ z in tr x ×ˢ tr y, L.edge z → z.1.2 = z.2.2) ∨
    (∀ᶠ z in tr x ×ˢ tr y, L.edge z) := by
  rcases x with ⟨i, n⟩ | n | u
  · exact L.fixed _ _ i (eventually_pure.mpr rfl) (em (n ∈ L.C i))
  · exact Or.inl (L.row n y)
  rcases u.property with hu | ⟨i, hi⟩
  · exact Or.inl ((L.no_edge u hu y).mono fun _ h he ↦ (h he).elim)
  exact L.fixed _ _ i ((M.fst_mem u.val {i}).mpr (by simp [hi]))
    ((M.lift _).mem_or_compl_mem _)

private theorem zero_or_pos (x : M.Space) (y : N.Space) :
    (x ∉ M.B ∧ Tendsto L.f (tr x ×ˢ tr y) (𝓝 0)) ∨
    ∃ c > 0, Tendsto L.f (tr x ×ˢ tr y) (𝓝 c) := by
  classical
  have row_or_end {K : Type} {A : System K} (a : A.Space) :
      (∃ n, ∀ᶠ z in tr a, z.2 = n) ∨ ∃ u, a = A.dest u := by
    rcases a with ⟨i, n⟩ | n | u
    · exact Or.inl ⟨n, eventually_pure.mpr rfl⟩
    · exact Or.inl ⟨n, A.same n⟩
    · exact Or.inr ⟨u, rfl⟩
  have aux {x : M.Space} {y : N.Space} {n}
      (hm : ∀ᶠ z in tr x ×ˢ tr y, min z.1.2 z.2.2 = n)
      (he : (∀ᶠ z in tr x ×ˢ tr y, z.1.2 ≠ z.2.2) ∨
        (∀ᶠ z in tr x ×ˢ tr y, z.1.2 = z.2.2)) :
      ∃ c > 0, Tendsto L.f (tr x ×ˢ tr y) (𝓝 c) := by
    by_cases h : ∀ᶠ z in tr x ×ˢ tr y, z.1.2 = z.2.2 ∨ L.edge z
    · refine ⟨1 / ((n : ℝ) + 1), by positivity, tendsto_nhds_of_eventually_eq ?_⟩
      filter_upwards [hm, h] with z hz hr
      simp only [f, ite_eq_left hr, hz]
    obtain he | he := he
    · obtain ht | ht := L.edge_cases x y
      · refine ⟨1, one_pos, tendsto_nhds_of_eventually_eq ?_⟩
        filter_upwards [he, ht] with z hz hr
        exact ite_eq_right (fun h ↦ hz (h.elim id hr))
      exact (h (ht.mono fun _ hz ↦ Or.inr hz)).elim
    exact (h (he.mono fun _ hz ↦ Or.inl hz)).elim
  rcases row_or_end x with ⟨n, hn⟩ | ⟨u, rfl⟩ <;>
    rcases row_or_end y with ⟨m, hm⟩ | ⟨v, rfl⟩
  · apply Or.inr
    refine aux (n := min n m) ?_ ?_
    · exact (hn.prod_mk hm).mono fun _ hz ↦ congrArg₂ min hz.1 hz.2
    by_cases h : n = m
    · exact Or.inr ((hn.prod_mk hm).mono fun _ hz ↦ hz.1.trans (h.trans hz.2.symm))
    exact Or.inl ((hn.prod_mk hm).mono fun _ hz e ↦ h (hz.1.symm.trans (e.trans hz.2)))
  · have hp := hn.prod_mk ((N.high v.val).eventually_gt_atTop n)
    exact Or.inr (aux (n := n)
      (hp.mono fun _ hz ↦ (min_eq_left (hz.1.le.trans hz.2.le)).trans hz.1)
      (Or.inl (hp.mono fun _ hz he ↦ hz.2.ne (hz.1.symm.trans he))))
  · have hp := ((M.high u.val).eventually_gt_atTop m).prod_mk hm
    exact Or.inr (aux (n := m)
      (hp.mono fun _ hz ↦ (min_eq_right (hz.2.le.trans hz.1.le)).trans hz.2)
      (Or.inl (hp.mono fun _ hz he ↦ hz.1.ne (hz.2.symm.trans he.symm))))
  by_cases h : ∀ᶠ z in tr (M.dest u) ×ˢ tr (N.dest v), L.edge z
  · have he : ¬M.Ordinary u.val := by
      intro hu
      have := M.adm.neBot
      have := N.adm.neBot
      have := tr_neBot (M.dest u)
      have := tr_neBot (N.dest v)
      obtain ⟨z, hz, hz'⟩ := (h.and (L.no_edge u hu _)).exists
      exact hz' hz
    left
    constructor
    · rintro (⟨n, hn⟩ | ⟨u', hu', hh⟩)
      · exact nomatch hn
      · have h : u = u' := Sum.inr.inj (Sum.inr.inj hh)
        exact he (h ▸ hu')
    have ht : Tendsto (fun z : Pair I J ↦ min z.1.2 z.2.2)
        (tr (M.dest u) ×ˢ tr (N.dest v)) atTop :=
      tendsto_atTop.mpr fun n ↦
        (((M.high u.val).eventually_ge_atTop n).prod_mk
          ((N.high v.val).eventually_ge_atTop n)).mono fun _ hz ↦ le_min hz.1 hz.2
    have hv : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) atTop (𝓝 0) :=
      tendsto_one_div_add_atTop_nhds_zero_nat
    exact (hv.comp ht).congr' (h.mono fun z he ↦
      (ite_eq_left (Or.inr he : z.1.2 = z.2.2 ∨ L.edge z)).symm)
  have hne : M.avg u.val ≠ N.avg v.val := by
    rcases u.property with ho | ⟨i, hi⟩
    · exact L.apart _ ho _
    intro he
    have he' : M.p i = N.avg v.val := by
      rw [hi] at he
      exact he
    obtain ⟨hc, hr⟩ := L.link i v he'
    have h1 : ∀ᶠ z in tr (M.dest u), z.1 = i ∧ z.2 ∈ L.C i := by
      apply Eventually.and ((M.fst_mem u.val {i}).mpr (by simp [hi]))
      change {k | L.C i ∈ M.p k} ∈ u.val
      rw [hi]
      exact hc
    apply h
    filter_upwards [h1.prod_mk hr] with z hz
    unfold edge
    rw [hz.1.1]
    exact ⟨hz.1.2, hz.2⟩
  obtain ⟨S, hs, ht⟩ := System.separate hne
  have h1 : ∀ᶠ z in tr (M.dest u), z.2 ∈ S := hs
  have h2 : ∀ᶠ z in tr (N.dest v), z.2 ∉ S := ht
  refine Or.inr ⟨1, one_pos, tendsto_nhds_of_eventually_eq ?_⟩
  have he := (L.edge_cases _ _).resolve_right h
  filter_upwards [h1.prod_mk h2, he] with z hz hr
  exact ite_eq_right (fun he : z.1.2 = z.2.2 ∨ L.edge z ↦ hz.2 ((he.elim id hr) ▸ hz.1))


/-- The diagonal converges to an omitted value in the product. -/
public theorem not_ccompact (h : Links M N) : ¬IsCCompactSubset (M.B ×ˢ N.B) := by
  obtain ⟨g, hg⟩ := exists_extension M.adm N.adm h.f fun x y ↦ by
    rcases h.zero_or_pos x y with h | ⟨c, -, hc⟩
    · exact ⟨0, h.2⟩
    · exact ⟨c, hc⟩
  intro he
  have h0 : (0 : ℝ) ∈ closure (g '' (M.B ×ˢ N.B)) := by
    apply mem_closure_of_tendsto
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
    refine Eventually.of_forall fun n ↦ ⟨(M.row n, N.row n), ⟨Or.inl (mem_range_self _),
      Or.inl (mem_range_self _)⟩, hg _ _ _ (tendsto_nhds_of_eventually_eq ?_)⟩
    have ht : ∀ᶠ z in tr (M.row n), z.2 = n := M.same n
    filter_upwards [ht.prod_mk (N.same n)] with z hz
    have he : z.1.2 = z.2.2 := hz.1.trans (show z.2.2 = n from hz.2).symm
    simp only [f, ite_eq_left (Or.inl he : z.1.2 = z.2.2 ∨ h.edge z), he,
      min_self, show z.2.2 = n from hz.2]
  rw [(he g).isClosed.closure_eq] at h0
  obtain ⟨⟨x, y⟩, hx, hh⟩ := h0
  obtain ⟨c, hc, hlim⟩ := (h.zero_or_pos x y).resolve_left fun hz ↦ hz.1 hx.1
  exact hc.ne ((hg _ _ _ hlim).symm.trans hh).symm

end Links

end TopologyByExample.OpenProblems.Resolved.MarkerRows
