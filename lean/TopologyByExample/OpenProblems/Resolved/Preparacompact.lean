/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# A preparacompact space which is not countably paracompact

Let `K` be the least ordinal of cardinality `𝔠⁺`. The space consists of isolated points `(n, j, η)`
with `n, j : ℕ` and `η : K`, of points `d n` whose neighbourhoods contain a tail of the `n`-th
column at all late levels, and of points `e h`, for `h : ℕ → ℕ`, whose neighbourhoods contain a
tail of a graph that dominates `h`, again at all late levels. The graphs are eventually disjoint.

Sets of size at most `𝔠` are closed and discrete, which makes the space preparacompact. It is
zero-dimensional, submetacompact and a `wrb`-space, and it is neither countably paracompact nor
expandable, because every choice of neighbourhoods of the points `d n` accumulates at some `e h`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Preparacompact

open PearlTopologyProceedings1

/-- The levels: the least well-order of cardinality `𝔠⁺`. -/
abbrev Level : Type := (Order.succ (𝔠 : Cardinal.{0})).ord.ToType

/-- The special points: `d n` and `e h`. -/
abbrev Special : Type := ℕ ⊕ (ℕ → ℕ)

theorem exists_level_gt {Q : Set Level} (hQ : #Q ≤ 𝔠) : ∃ ξ, ∀ x ∈ Q, x < ξ := by
  rw [← not_isCofinal_iff]
  intro h
  have h1 := Order.cof_le h
  rw [Ordinal.cof_toType, (isRegular_succ aleph0_le_continuum).cof_ord] at h1
  exact (h1.trans hQ).not_gt (Order.lt_succ _)

theorem mk_special : #Special ≤ 𝔠 := by
  simp [Special]

/-- A graph that dominates `h`; different functions have eventually disjoint graphs. -/
@[expose] def graph (h : ℕ → ℕ) (n : ℕ) : ℕ :=
  Nat.pair (h n) (Encodable.encode ((List.range (n + 1)).map h))

theorem le_graph (h : ℕ → ℕ) (n : ℕ) : h n ≤ graph h n := Nat.left_le_pair _ _

theorem graph_ne {h h' : ℕ → ℕ} {m n : ℕ} (hm : h m ≠ h' m) (hmn : m ≤ n) :
    graph h n ≠ graph h' n := by
  intro he
  have h1 := Encodable.encode_injective (Nat.pair_eq_pair.1 he).2
  exact hm (List.map_inj_left.1 h1 m (List.mem_range.2 (by omega)))

/-- The trace of the `k`-th neighbourhood of a special point on a level. -/
@[expose] def trace : Special → ℕ → Set (ℕ × ℕ)
  | .inl n, k => {p | p.1 = n ∧ k ≤ p.2}
  | .inr h, k => {p | k ≤ p.1 ∧ p.2 = graph h p.1}

theorem trace_anti (s : Special) {k l : ℕ} (h : k ≤ l) : trace s l ⊆ trace s k := by
  rcases s with n | f
  · exact fun p hp => ⟨hp.1, h.trans hp.2⟩
  · exact fun p hp => ⟨h.trans hp.1, hp.2⟩

theorem exists_disjoint {s t : Special} (hst : s ≠ t) (k : ℕ) :
    ∃ l, Disjoint (trace s k) (trace t l) := by
  rcases s with n | f <;> rcases t with m | g
  · refine ⟨0, disjoint_left.2 fun p hp hq => hst ?_⟩
    rw [← hp.1, ← hq.1]
  · refine ⟨n + 1, disjoint_left.2 fun p hp hq => ?_⟩
    have h1 : p.1 = n := hp.1
    have h2 : n + 1 ≤ p.1 := hq.1
    omega
  · refine ⟨graph f m + 1, disjoint_left.2 fun p hp hq => ?_⟩
    have h1 : p.1 = m := hq.1
    have h2 : graph f m + 1 ≤ p.2 := hq.2
    have h3 : p.2 = graph f p.1 := hp.2
    rw [h1] at h3
    omega
  · obtain ⟨m, hm⟩ := ne_iff.1 fun h : f = g => hst (congrArg _ h)
    refine ⟨m, disjoint_left.2 fun p hp hq => ?_⟩
    exact graph_ne hm hq.1 (hp.2.symm.trans hq.2)

/-- The space: special points and isolated points. -/
@[expose] def Space : Type := Special ⊕ (ℕ × ℕ) × Level

/-- A basic neighbourhood of a special point. -/
@[expose] def nbhd (s : Special) (k : ℕ) (ξ : Level) : Set Space :=
  {x | x = .inl s ∨ ∃ p ∈ trace s k, ∃ η, ξ ≤ η ∧ x = .inr (p, η)}

theorem mem_nbhd (s : Special) (k : ℕ) (ξ : Level) : (.inl s : Space) ∈ nbhd s k ξ := Or.inl rfl

theorem inl_mem_nbhd {s t : Special} {k : ℕ} {ξ : Level} :
    (.inl t : Space) ∈ nbhd s k ξ ↔ t = s :=
  ⟨fun h => h.elim (fun h => Sum.inl_injective h) fun ⟨_, _, _, _, h⟩ => absurd h Sum.inl_ne_inr,
    fun h => h ▸ mem_nbhd _ _ _⟩

theorem inr_mem_nbhd {s : Special} {k : ℕ} {ξ : Level} {p : ℕ × ℕ} {η : Level} :
    (.inr (p, η) : Space) ∈ nbhd s k ξ ↔ p ∈ trace s k ∧ ξ ≤ η := by
  refine ⟨fun h => h.elim (fun h => absurd h Sum.inr_ne_inl) ?_, fun h =>
    Or.inr ⟨p, h.1, η, h.2, rfl⟩⟩
  rintro ⟨q, hq, ζ, hζ, h⟩
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Sum.inr_injective h)
  exact ⟨hq, hζ⟩

theorem nbhd_anti (s : Special) {k l : ℕ} {ξ ζ : Level} (hk : k ≤ l) (hξ : ξ ≤ ζ) :
    nbhd s l ζ ⊆ nbhd s k ξ := by
  rintro (t | ⟨p, η⟩) h
  · exact inl_mem_nbhd.2 (inl_mem_nbhd.1 h)
  · exact inr_mem_nbhd.2 ⟨trace_anti s hk (inr_mem_nbhd.1 h).1, hξ.trans (inr_mem_nbhd.1 h).2⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ s : Special, (.inl s : Space) ∈ U → ∃ k ξ, nbhd s k ξ ⊆ U
  isOpen_univ s _ := ⟨0, (exists_level_gt (Q := ∅) (by simp)).choose, subset_univ _⟩
  isOpen_inter U V hU hV s hs := by
    obtain ⟨k, ξ, h⟩ := hU s hs.1
    obtain ⟨l, ζ, h'⟩ := hV s hs.2
    exact ⟨max k l, max ξ ζ, subset_inter
      ((nbhd_anti s (le_max_left _ _) (le_max_left _ _)).trans h)
      ((nbhd_anti s (le_max_right _ _) (le_max_right _ _)).trans h')⟩
  isOpen_sUnion 𝒰 h𝒰 s hs := by
    obtain ⟨U, hU, hsU⟩ := hs
    obtain ⟨k, ξ, h⟩ := h𝒰 U hU s hsU
    exact ⟨k, ξ, h.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ ∀ s : Special, (.inl s : Space) ∈ U → ∃ k ξ, nbhd s k ξ ⊆ U := Iff.rfl

theorem isOpen_nbhd (s : Special) (k : ℕ) (ξ : Level) : IsOpen (nbhd s k ξ) := by
  intro t ht
  obtain rfl := inl_mem_nbhd.1 ht
  exact ⟨k, ξ, Subset.rfl⟩

theorem isOpen_isolated (p : (ℕ × ℕ) × Level) : IsOpen ({.inr p} : Set Space) :=
  fun _ h => absurd h Sum.inl_ne_inr

theorem isClosed_nbhd (s : Special) (k : ℕ) (ξ : Level) : IsClosed (nbhd s k ξ) := by
  rw [← isOpen_compl_iff]
  intro t ht
  obtain ⟨l, hl⟩ := exists_disjoint (fun h : s = t => ht (inl_mem_nbhd.2 h.symm)) k
  refine ⟨l, ξ, ?_⟩
  rintro (u | ⟨p, η⟩) h h'
  · exact ht (inl_mem_nbhd.1 h ▸ h')
  · exact disjoint_left.1 hl (inr_mem_nbhd.1 h').1 (inr_mem_nbhd.1 h).1

/-- Sets of size at most `𝔠` have no limit points. -/
theorem notMem_closure {Q : Set Space} (hQ : #Q ≤ 𝔠) (x : Space) : x ∉ closure (Q \ {x}) := by
  rcases x with s | p
  · obtain ⟨ξ, hξ⟩ := exists_level_gt (Q := {η | ∃ p, (.inr (p, η) : Space) ∈ Q}) (by
      have : ∀ η : {η | ∃ p, (.inr (p, η) : Space) ∈ Q}, ∃ p, (.inr (p, η.val) : Space) ∈ Q :=
        fun η => η.property
      choose f hf using this
      refine (mk_le_of_injective (f := fun η => (⟨_, hf η⟩ : Q)) fun η ζ h => ?_).trans hQ
      exact Subtype.ext (Prod.mk.inj (Sum.inr_injective (Subtype.mk.inj h))).2)
    intro h
    obtain ⟨y, hy, hyQ, hys⟩ := mem_closure_iff.1 h _ (isOpen_nbhd s 0 ξ) (mem_nbhd s 0 ξ)
    rcases y with t | ⟨p, η⟩
    · exact hys (congrArg _ (inl_mem_nbhd.1 hy))
    · exact (hξ η ⟨p, hyQ⟩).not_ge (inr_mem_nbhd.1 hy).2
  · intro h
    obtain ⟨y, hy, -, hyp⟩ := mem_closure_iff.1 h _ (isOpen_isolated p) rfl
    exact hyp hy

instance : T1Space Space := by
  refine ⟨fun x => ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  have h := notMem_closure (Q := {x}) (by simpa using nat_lt_continuum 1 |>.le) y
  refine ⟨(closure ({x} \ {y}))ᶜ, compl_subset_compl.2 fun z hz => subset_closure ⟨hz, ?_⟩,
    isClosed_closure.isOpen_compl, h⟩
  exact fun h' => hy (h'.symm.trans hz)

theorem isClopen_isolated (p : (ℕ × ℕ) × Level) : IsClopen ({.inr p} : Set Space) :=
  ⟨isClosed_singleton, isOpen_isolated p⟩

instance : RegularSpace Space := by
  refine .of_exists_mem_nhds_isClosed_subset fun x U hU => ?_
  obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.1 hU
  rcases x with s | p
  · obtain ⟨k, ξ, h⟩ := hV s hxV
    exact ⟨_, (isOpen_nbhd s k ξ).mem_nhds (mem_nbhd s k ξ), isClosed_nbhd s k ξ, h.trans hVU⟩
  · exact ⟨_, (isOpen_isolated p).mem_nhds rfl, isClosed_singleton,
      singleton_subset_iff.2 (hVU hxV)⟩

/-- A refinement of an open cover by basic sets, indexed by the points. -/
theorem exists_refinement {𝒰 : Set (Set Space)} (hO : ∀ U ∈ 𝒰, IsOpen U) (hc : ⋃₀ 𝒰 = Set.univ) :
    ∃ (k : Special → ℕ) (ξ : Special → Level), ∀ s, ∃ U ∈ 𝒰, nbhd s (k s) (ξ s) ⊆ U := by
  have h : ∀ s, ∃ k ξ, ∃ U ∈ 𝒰, nbhd s k ξ ⊆ U := fun s => by
    obtain ⟨U, hU, hs⟩ := mem_sUnion.1 (hc.ge (mem_univ (.inl s : Space)))
    obtain ⟨k, ξ, h⟩ := hO U hU s hs
    exact ⟨k, ξ, U, hU, h⟩
  choose k ξ h using h
  exact ⟨k, ξ, h⟩

/-- The basic set at each point given by indices for the special points. -/
@[expose] def member (k : Special → ℕ) (ξ : Special → Level) : Space → Set Space
  | .inl s => nbhd s (k s) (ξ s)
  | .inr p => {.inr p}

theorem mem_member (k : Special → ℕ) (ξ : Special → Level) (x : Space) : x ∈ member k ξ x := by
  rcases x with s | p
  · exact mem_nbhd _ _ _
  · rfl

theorem isOpen_member (k : Special → ℕ) (ξ : Special → Level) (x : Space) :
    IsOpen (member k ξ x) := by
  rcases x with s | p
  · exact isOpen_nbhd _ _ _
  · exact isOpen_isolated _

theorem member_subset {𝒰 : Set (Set Space)} (hc : ⋃₀ 𝒰 = Set.univ) {k : Special → ℕ}
    {ξ : Special → Level} (h : ∀ s, ∃ U ∈ 𝒰, nbhd s (k s) (ξ s) ⊆ U) (x : Space) :
    ∃ U ∈ 𝒰, member k ξ x ⊆ U := by
  rcases x with s | p
  · exact h s
  · obtain ⟨U, hU, hp⟩ := mem_sUnion.1 (hc.ge (mem_univ (.inr p : Space)))
    exact ⟨U, hU, singleton_subset_iff.2 hp⟩

theorem isPreparacompact : IsPreparacompact Space := by
  refine ⟨inferInstance, fun 𝒰 hO hc => ?_⟩
  obtain ⟨k, ξ, h⟩ := exists_refinement hO hc
  refine ⟨Space, member k ξ, fun x => ⟨isOpen_member k ξ x, member_subset hc h x⟩,
    eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, mem_member k ξ x⟩, ?_⟩
  rintro B p q - hpq - - ⟨x, hx⟩
  refine ⟨x, ?_⟩
  let P : Set Space := {y | ∃ i : B, (∃ s, i.val = .inl s) ∧ p i = y}
  have hP : #P ≤ 𝔠 := by
    have hf : ∀ y : P, ∃ s : Special, ∃ i : B, i.val = .inl s ∧ p i = y.val := by
      rintro ⟨y, i, ⟨s, hs⟩, hy⟩
      exact ⟨s, i, hs, hy⟩
    choose f hf using hf
    refine (mk_le_of_injective (f := f) fun y z hyz => ?_).trans mk_special
    obtain ⟨i, hi, hy⟩ := hf y
    obtain ⟨j, hj, hz⟩ := hf z
    have hij : i = j := Subtype.ext (hi.trans ((congrArg _ hyz).trans hj.symm))
    exact Subtype.ext (hy.symm.trans ((congrArg p hij).trans hz))
  have hsub : range p \ {x} ⊆ (P \ {x}) ∪ (range q \ {x}) := by
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    rcases hs : i.val with s | r
    · exact Or.inl ⟨⟨i, ⟨s, hs⟩, rfl⟩, hi⟩
    · have h1 := (hpq i).1
      have h2 := (hpq i).2
      rw [hs] at h1 h2
      have h3 : p i = q i := (show p i = .inr r from h1).trans (show q i = .inr r from h2).symm
      exact Or.inr ⟨⟨i, h3.symm⟩, hi⟩
  have h1 := closure_mono hsub hx
  rw [closure_union] at h1
  exact h1.resolve_left (notMem_closure hP x)

theorem isAlephPreparacompact : IsAlephPreparacompact Space := by
  refine ⟨inferInstance, fun 𝒰 hO hc => ?_⟩
  obtain ⟨ι, H, h1, h2, h3⟩ := isPreparacompact.2 𝒰 hO hc
  exact ⟨ι, H, h1, h2, fun B p q hB => h3 B p q fun hf => hB hf.countable⟩

theorem isSubmetacompact : IsSubmetacompact Space := by
  intro 𝒰 hO hc
  obtain ⟨k, ξ, h⟩ := exists_refinement hO hc
  let κ : ℕ → Special → ℕ := fun m s => max (k s) m
  have h' : ∀ m s, ∃ U ∈ 𝒰, nbhd s (κ m s) (ξ s) ⊆ U := fun m s => by
    obtain ⟨U, hU, hs⟩ := h s
    exact ⟨U, hU, (nbhd_anti s (le_max_left _ _) le_rfl).trans hs⟩
  refine ⟨fun m => range (member (κ m) ξ), fun m => ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨isOpen_member _ _ _, member_subset hc (h' m) x⟩
  · exact eq_univ_of_forall fun x => mem_sUnion.2 ⟨_, mem_range_self x, mem_member _ _ x⟩
  · rintro (s | ⟨p, η⟩)
    · refine ⟨0, (finite_singleton (member (κ 0) ξ (.inl s))).subset ?_⟩
      rintro _ ⟨⟨t | q, rfl⟩, ht⟩
      · obtain rfl := inl_mem_nbhd.1 ht
        rfl
      · exact absurd ht Sum.inl_ne_inr
    · refine ⟨p.1 + 1, (toFinite {member (κ (p.1 + 1)) ξ (.inr (p, η)),
        member (κ (p.1 + 1)) ξ (.inl (.inl p.1))}).subset ?_⟩
      rintro _ ⟨⟨(n | f) | q, rfl⟩, ht⟩
      · have h1 : p.1 = n := (inr_mem_nbhd.1 ht).1.1
        exact Or.inr (by rw [h1]; rfl)
      · have h1 : κ (p.1 + 1) (.inr f) ≤ p.1 := (inr_mem_nbhd.1 ht).1.1
        have h2 : p.1 + 1 ≤ κ (p.1 + 1) (.inr f) := le_max_right _ _
        omega
      · have h1 : (.inr (p, η) : Space) = .inr q := ht
        exact Or.inl (congrArg _ h1.symm)

theorem isWrbSpace : IsWrbSpace Space := by
  rintro (s | p)
  · refine ⟨fun k => range (nbhd s k), fun k => ⟨⟨?_, ?_⟩, ?_⟩, ?_⟩
    · rintro ⟨f, hf, hlt⟩
      choose ξ hξ using hf
      refine not_strictAnti_of_wellFoundedLT ξ (strictAnti_nat_of_succ_lt fun n => ?_)
      refine not_le.1 fun hle => (hlt n).2 ?_
      rw [← hξ n, ← hξ (n + 1)]
      exact nbhd_anti s le_rfl hle
    · intro 𝒢 h𝒢 hinf hne
      obtain ⟨A, hA, B, hB, hAB⟩ := hinf.nontrivial
      obtain ⟨ξ, rfl⟩ := h𝒢 hA
      obtain ⟨ζ, rfl⟩ := h𝒢 hB
      rcases le_total ξ ζ with h | h
      · exact absurd (nbhd_anti s le_rfl h) (hne _ hB _ hA hAB.symm)
      · exact absurd (nbhd_anti s le_rfl h) (hne _ hA _ hB hAB)
    · rintro _ ⟨ξ, rfl⟩
      exact ⟨isOpen_nbhd s k ξ, mem_nbhd s k ξ⟩
    · intro W hW hs
      obtain ⟨k, ξ, h⟩ := hW s hs
      exact ⟨k, _, mem_range_self ξ, h⟩
  · refine ⟨fun _ => {{.inr p}}, fun k => ⟨⟨?_, ?_⟩, ?_⟩, fun W _ hp => ?_⟩
    · rintro ⟨f, hf, hlt⟩
      exact (hlt 0).ne ((hf 0).trans (hf 1).symm)
    · intro 𝒢 h𝒢 hinf
      exact absurd ((finite_singleton _).subset h𝒢) hinf
    · rintro _ rfl
      exact ⟨isOpen_isolated p, rfl⟩
    · exact ⟨0, _, rfl, singleton_subset_iff.2 hp⟩

/-- Every choice of neighbourhoods of the points `d n` accumulates somewhere. -/
theorem not_locallyFinite {V : ℕ → Set Space} (hV : ∀ n, IsOpen (V n))
    (hd : ∀ n, (.inl (.inl n) : Space) ∈ V n) : ¬ LocallyFinite V := by
  intro hf
  choose g ξ hg using fun n => hV n _ (hd n)
  let e : Space := .inl (.inr g)
  obtain ⟨t, ht, hfin⟩ := hf e
  obtain ⟨O, hOt, hO, hgO⟩ := mem_nhds_iff.1 ht
  obtain ⟨m, ζ, h⟩ := hO (.inr g) hgO
  refine (Ici_infinite m) (hfin.subset fun n hn => ?_)
  refine ⟨.inr ((n, graph g n), max (ξ n) ζ), hg n ?_, hOt (h ?_)⟩
  · exact inr_mem_nbhd.2 ⟨⟨rfl, le_graph g n⟩, le_max_left _ _⟩
  · exact inr_mem_nbhd.2 ⟨⟨hn, rfl⟩, le_max_right _ _⟩

theorem not_countablyParacompactSpace : ¬ CountablyParacompactSpace Space := by
  intro hc
  obtain ⟨ξ, -⟩ := exists_level_gt (Q := ∅) (by simp)
  let O : ℕ → Set Space := fun n => nbhd (.inl n) 0 ξ
  let R : Set Space := (range fun n : ℕ => (.inl (.inl n) : Space))ᶜ
  have hR : IsOpen R := by
    have hdisc : IsClosed (X := Space) (range fun n : ℕ => (.inl (.inl n) : Space)) := by
      rw [← closure_subset_iff_isClosed]
      intro x hx
      by_contra hxr
      refine notMem_closure (Q := range fun n : ℕ => (.inl (.inl n) : Space)) ?_ x ?_
      · exact mk_range_le.trans (by simpa using aleph0_le_continuum)
      · rwa [sdiff_singleton_eq_self hxr]
    exact hdisc.isOpen_compl
  obtain ⟨𝒱, hopen, hcov, hfin, href⟩ := hc.locallyFinite_refinement (insert R (range O))
    ((countable_range O).insert R) (by
      rintro _ (rfl | ⟨n, rfl⟩)
      · exact hR
      · exact isOpen_nbhd _ _ _) (by
      refine eq_univ_of_forall fun x => ?_
      by_cases hx : x ∈ range fun n : ℕ => (.inl (.inl n) : Space)
      · obtain ⟨n, rfl⟩ := hx
        exact ⟨O n, Or.inr ⟨n, rfl⟩, mem_nbhd _ _ _⟩
      · exact ⟨R, Or.inl rfl, hx⟩)
  have hV : ∀ n : ℕ, ∃ V : 𝒱, (.inl (.inl n) : Space) ∈ V.val := fun n => by
    obtain ⟨V, hV, hn⟩ := mem_sUnion.1 (hcov.ge (mem_univ (.inl (.inl n) : Space)))
    exact ⟨⟨V, hV⟩, hn⟩
  choose V hV using hV
  have hsub : ∀ n, (V n).val ⊆ O n := fun n => by
    obtain ⟨U, hU, hVU⟩ := href _ (V n).property
    rcases hU with rfl | ⟨m, rfl⟩
    · exact absurd (mem_range_self n) (hVU (hV n))
    · have h : n = m := Sum.inl_injective (inl_mem_nbhd.1 (hVU (hV n)))
      rw [h] at hVU ⊢
      exact hVU
  have hinj : Injective V := fun m n h =>
    Sum.inl_injective (inl_mem_nbhd.1 (hsub n (h ▸ hV m)))
  exact not_locallyFinite (fun n => hopen _ (V n).property) hV (hfin.comp_injective hinj)

theorem not_isExpandable : ¬ IsExpandable Space := by
  intro he
  obtain ⟨ξ, -⟩ := exists_level_gt (Q := ∅) (by simp)
  obtain ⟨U, hU, hf⟩ := he ℕ (fun n => {.inl (.inl n)}) (fun n => isClosed_singleton) (by
    rintro (s | p)
    · refine ⟨_, (isOpen_nbhd s 0 ξ).mem_nhds (mem_nbhd _ _ _), ?_⟩
      refine Set.Subsingleton.finite ?_
      rintro m ⟨_, rfl, hm⟩ n ⟨_, rfl, hn⟩
      exact Sum.inl_injective ((inl_mem_nbhd.1 hm).trans (inl_mem_nbhd.1 hn).symm)
    · refine ⟨_, (isOpen_isolated p).mem_nhds rfl, ?_⟩
      refine (finite_empty (α := ℕ)).subset ?_
      rintro m ⟨_, rfl, hm⟩
      exact Sum.inl_ne_inr hm)
  exact not_locallyFinite (fun n => (hU n).1) (fun n => (hU n).2 rfl) hf

/-- A preparacompact Hausdorff space need not be countably paracompact. -/
theorem op3711 : ¬ PearlD03PreparacompactIsCountablyParacompact := fun h =>
  not_countablyParacompactSpace (h Space isPreparacompact)

/-- A preparacompact Hausdorff space need not be expandable. -/
theorem op3712 : ¬ PearlD03PreparacompactIsExpandable := fun h =>
  not_isExpandable (h Space isPreparacompact)

/-- A regular, submetacompact and `ℵ`-preparacompact `wrb`-space need not be paracompact. -/
theorem op3719 : ¬ PearlD29RegularWrbSubmetacompactAlephPrePara := fun h => by
  have := h Space inferInstance inferInstance isWrbSpace isSubmetacompact isAlephPreparacompact
  refine not_countablyParacompactSpace ⟨fun U _ hU hcov => ?_⟩
  obtain ⟨β, t, ht, hc, hf, hr⟩ := ParacompactSpace.locallyFinite_refinement U Subtype.val
    (fun u => hU _ u.property) (by rw [← sUnion_eq_iUnion, hcov])
  refine ⟨range t, forall_mem_range.2 ht, by rw [sUnion_range, hc], hf.on_range, ?_⟩
  rintro _ ⟨b, rfl⟩
  obtain ⟨u, hu⟩ := hr b
  exact ⟨u.val, u.property, hu⟩

end TopologyByExample.OpenProblems.Resolved.Preparacompact
