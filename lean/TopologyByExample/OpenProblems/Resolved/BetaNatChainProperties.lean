/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Spaces.LeafBundle005
import all TopologyByExample.OpenProblems.Resolved.BetaNatPseudoradial

/-!
# The chain construction captures almost all of every convergent set

David R. MacIver's construction with Claude for TBE-OP-11337 supplies a
pseudoradial space containing βℕ. Its convergence lemmas in fact yield α₁.
At the end of an ordinary sequence retain each tail and the old ultrafilters
that contain every set common to that tail. Every convergent set is almost
contained in each such test set. Taking the nth cut of the nth set therefore
loses only finitely many points per set and the union still converges.

The old points are exactly the maximal points of the specialization order.
They give an invariant copy of βℕ with infinitely many orbits. The principal
ultrafilters are a countable dense collection of isolated points. New chains
starting with them witness a failure of semiregularity and give a closed
discrete subspace of size at least the continuum.

The chain estimates are adapted from the proof by Claude (Anthropic) working under the
direction of David R. MacIver. The extensions in this file were written by
Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.BetaNatPseudoradial

open Alpha RadialMore

/-- The test sets need not be neighbourhoods. For the given sequence
it suffices that the nth cut loses finitely many points in row n. -/
private theorem diagonalCuts {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}
    (hs : ∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges x (s n))
    (G : ℕ → Set X) (hcut : ∀ n, (s n \ G n).Finite)
    (hsmall : ∀ U ∈ 𝓝 x, ∀ᶠ n in atTop, G n ⊆ U) :
    ∃ A ⊆ ⋃ n, s n, A.Countable ∧ A.Infinite ∧ Converges x A ∧ Captures s A .one := by
  let A := ⋃ n, s n ∩ G n
  have hc (n) : (s n \ A).Finite := by
    exact (hcut n).subset fun y hy ↦
      ⟨hy.1, fun h ↦ hy.2 (mem_iUnion.mpr ⟨n, hy.1, h⟩)⟩
  have hi : A.Infinite := by
    refine ((hs 0).2.1.sdiff (hc 0)).mono fun y hy ↦ ?_
    by_contra h
    exact hy.2 ⟨hy.1, h⟩
  refine ⟨A, iUnion_mono fun _ ↦ inter_subset_left,
    countable_iUnion fun n ↦ (hs n).1.mono inter_subset_left, hi, ?_, hc⟩
  intro U hU
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hsmall U hU)
  refine ((finite_Iio N).biUnion (t := fun n ↦ s n \ U) fun n _ ↦
    (hs n).2.2 U hU).subset ?_
  rintro y ⟨hy, hyU⟩
  obtain ⟨n, hys, hyg⟩ := mem_iUnion.mp hy
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun hn ↦ hyU (hN n hn hyg), hys, hyU⟩

/-- An embedded copy of βℕ consisting of exactly the maximal points forces
infinitely many homeomorphism orbits in the ambient space. -/
public theorem infinite_orbits_of_maximal_betaNat {X : Type} [TopologicalSpace X]
    {i : Ultrafilter ℕ → X} (hi : IsEmbedding i)
    (hm : ∀ x, x ∈ range i ↔ ∀ y, y ⤳ x → y = x) :
    ¬FinitelyManyOrbitsSpace X := by
  have keep (h : X ≃ₜ X) (x : X) (hx : x ∈ range i) : h x ∈ range i := by
    apply (hm _).mpr
    intro y hy
    apply h.symm.injective
    rw [h.symm_apply_apply]
    exact (hm x).mp hx _ (by simpa only [h.symm_apply_apply] using hy.map h.symm.continuous)
  have inv (h : X ≃ₜ X) (x : X) : x ∈ range i ↔ h x ∈ range i :=
    ⟨keep h x, fun hx ↦ by simpa only [h.symm_apply_apply] using keep h.symm _ hx⟩
  intro hfin
  apply StoneCechNaturals.infinite_orbits
  apply (Homeomorph.finitelyManyOrbitsSpace_iff hi.toHomeomorph).mpr
  obtain ⟨S, hs, hS⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp hfin
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨(Subtype.val : range i → X) ⁻¹' S, hs.preimage Subtype.val_injective.injOn, ?_⟩
  intro x
  obtain ⟨s, hsS, h, he⟩ := hS x.val
  have hsi := (inv h s).mpr (by rw [he]; exact x.property)
  exact ⟨⟨s, hsi⟩, hsS, h.sets (Set.ext (inv h)), Subtype.ext he⟩

namespace Point

private theorem alphaOne : Space .one Point := by
  constructor
  intro x s hs _
  obtain ⟨a, rfl⟩ := x.exists_at
  cases h : node a with
  | leaf u => exact (not_converges_old (by rw [h]; rfl) (hs 0).1 (hs 0).2.1 (hs 0).2.2).elim
  | lim q E f => exact (not_converges_old (by rw [h]; rfl) (hs 0).1 (hs 0).2.1 (hs 0).2.2).elim
  | long E f =>
    let F := old '' {t : Ultrafilter ℕ | (t : Filter ℕ) ≤ (pointAt a).trace}
    refine diagonalCuts hs (fun _ ↦ F) (fun k ↦ ?_) (fun U hU ↦ ?_)
    · have hn := new_part (a := a) (fun g hg ↦ by rw [h] at hg; cases hg)
        (hs k).1 (hs k).2.2
      refine ((hn.union ((old_part h (hs k).2.2).image old)).union
        (finite_singleton (pointAt a))).subset ?_
      rintro y ⟨hy, hyF⟩
      by_cases he : y = pointAt a
      · exact .inr he
      obtain ⟨u, rfl⟩ | ⟨c, rfl⟩ := y.cases
      · exact .inl (.inr ⟨u, ⟨hy, fun hu ↦ hyF ⟨u, hu, rfl⟩⟩, rfl⟩)
      · exact .inl (.inl ⟨hy, fun u heq ↦ old_ne_new u c heq.symm, he⟩)
    · refine Eventually.of_forall fun _ ↦ ?_
      rintro _ ⟨u, hu, rfl⟩
      exact old_mem hu hU
  | seq f =>
    let G (k : ℕ) : Set Point := {y | (∃ n ≥ k, y = pointAt (down a (.inl n))) ∨
      ∃ t, Late f k t ∧ y = old t}
    refine diagonalCuts hs G (fun k ↦ ?_) (fun U hU ↦ ?_)
    · have hnew := new_part_seq h (hs k).1 (hs k).2.2
      have hold := (old_part_seq h (hs k).2.2 k).image old
      refine (((hnew.union hold).union (finite_singleton (pointAt a))).union
        ((finite_Iio k).image fun n ↦ pointAt (down a (.inl n)))).subset ?_
      rintro y ⟨hy, hyG⟩
      by_cases he : y = pointAt a
      · exact .inl (.inr he)
      by_cases hyc : ∃ n, y = pointAt (down a (.inl n))
      · obtain ⟨n, hn⟩ := hyc
        exact .inr ⟨n, lt_of_not_ge (fun hnk ↦ hyG (.inl ⟨n, hnk, hn⟩)), hn.symm⟩
      push Not at hyc
      obtain ⟨u, rfl⟩ | ⟨c, rfl⟩ := y.cases
      · exact .inl (.inl (.inr ⟨u, ⟨hy, fun hu ↦ hyG (.inr ⟨u, hu, rfl⟩)⟩, rfl⟩))
      · exact .inl (.inl (.inl ⟨hy, fun u heq ↦ old_ne_new u c heq.symm, he, hyc⟩))
    · obtain ⟨b, C, hb, hC, hx, hUb⟩ := mem_nhds.mp hU
      have h1 := trace_tail hb
      have h2 := hC.2 a hx
      rw [tail_seq h, eventually_map] at h1 h2
      obtain ⟨N, hN⟩ := eventually_atTop.mp (h1.and h2)
      refine eventually_atTop.mpr ⟨N, fun k hk y hy ↦ ?_⟩
      rcases hy with ⟨m, hmk, rfl⟩ | ⟨t, ht, rfl⟩
      · exact hUb _ (hN m (hk.trans hmk)).1 (hN m (hk.trans hmk)).2
      · refine hUb _ (ht b fun m hmk ↦ ?_) (hC.1 t)
        have := (hN m (hk.trans hmk)).1
        rwa [trace_at, node_down, h] at this

/-- A filter containing a singleton can tend under a map only to the image of that point. -/
private theorem value_of_singleton {f : Filter ℕ} [f.NeBot] {n : ℕ}
    (hn : {n} ∈ f) {e : ℕ → unitInterval} {x : unitInterval}
    (he : Tendsto e f (𝓝 x)) : x = e n :=
  tendsto_nhds_unique he (tendsto_const_nhds.congr' <|
    Filter.mem_of_superset hn fun _ ha ↦ congrArg e (mem_singleton_iff.mp ha).symm)

/-- At the end of a chain of distinct labels a singleton cannot belong to the trace. -/
private theorem singleton_trace (y : Point) (n : ℕ) (hn : {n} ∈ y.trace) :
    y = old (pure n) := by
  obtain ⟨u, rfl⟩ | ⟨a, rfl⟩ := y.cases
  · obtain ⟨k, hk, hu⟩ := Ultrafilter.eq_pure_of_finite_mem
      (f := u) (finite_singleton n) hn
    rw [hu, mem_singleton_iff.mp hk]
  have hg := node_good a.val
  have hv := a.property
  change {n} ∈ (node a.val).flt at hn
  cases h : node a.val with
  | leaf u => rw [h] at hv; cases hv
  | lim q E f => rw [h] at hv; cases hv
  | seq f =>
    rw [h] at hn hg
    obtain ⟨⟨e, x, hx, he⟩, hf⟩ := hg
    have eq (i : ℕ) (hi : {n} ∈ (f i).flt) : x i = e n := by
      have := (hf i).neBot
      exact value_of_singleton hi (he i)
    obtain ⟨k, hk⟩ := eventually_atTop.mp (show ∀ᶠ i in atTop, {n} ∈ (f i).flt from
      mem_bind'.mp hn)
    exact (Nat.ne_of_lt (Nat.lt_succ_self k) (hx ((eq k (hk k le_rfl)).trans
      (eq (k + 1) (hk (k + 1) (Nat.le_succ k))).symm))).elim
  | long E f =>
    rw [h] at hn hg
    obtain ⟨hL, ⟨e, x, hx, he⟩, hf⟩ := hg
    have := hL.1
    have eq (i : Order E) (hi : {n} ∈ (f (entry E i)).flt) : x i = e n := by
      have := (hf (entry E i)).neBot
      exact value_of_singleton hi (he i)
    obtain ⟨k, hk⟩ := eventually_atTop.mp
      (show ∀ᶠ i : Order E in atTop, {n} ∈ (f (entry E i)).flt from mem_bind'.mp hn)
    obtain ⟨l, hl⟩ := hL.2 fun _ ↦ k
    exact ((hl 0).ne (hx ((eq k (hk k le_rfl)).trans (eq l (hk l (hl 0).le)).symm))).elim

private theorem isolated (n : ℕ) : IsOpen ({old (pure n)} : Set Point) := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro y rfl
  exact mem_nhds.mpr ⟨{n}, ∅, (show n ∈ ({n} : Set ℕ) from rfl), thin_empty, id,
    fun y hy _ ↦ singleton_trace y n hy⟩

private theorem dense_isolated (U : Set Point) (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ n : ℕ, old (pure n) ∈ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨b, C, hb, hC, _, hu⟩ := mem_nhds.mp (hU.mem_nhds hx)
  have := x.trace_neBot
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hb
  exact ⟨n, hu (old (pure n)) hn (hC.1 _)⟩

private theorem piWeight : CountablePiWeight Point := by
  refine CountablePiWeight.of_isolated
    (countable_range (fun n : ℕ ↦ old (pure n))) fun U hU hne ↦ ?_
  obtain ⟨n, hn⟩ := dense_isolated U hU hne
  exact ⟨_, ⟨n, rfl⟩, hn, isolated n⟩

private theorem baire : BaireSpace Point := by
  constructor
  intro V _ hV
  refine dense_iff_inter_open.mpr fun U hU hne ↦ ?_
  obtain ⟨n, hn⟩ := dense_isolated U hU hne
  refine ⟨_, hn, mem_iInter.mpr fun k ↦ ?_⟩
  obtain ⟨y, hy, hyV⟩ := (hV k).inter_open_nonempty _ (isolated n) (singleton_nonempty _)
  exact mem_singleton_iff.mp hy ▸ hyV

private theorem pseudocompact : PseudocompactSpace Point := by
  have hd : Dense (range old) := by
    refine dense_iff_inter_open.mpr fun U hU hne ↦ ?_
    obtain ⟨n, hn⟩ := dense_isolated U hU hne
    exact ⟨_, hn, pure n, rfl⟩
  constructor
  intro f
  have hc := (isCompact_range old_embedding.continuous).image f.continuous
  have hsub := f.continuous.range_subset_closure_image_dense hd
  rw [hc.isClosed.closure_eq] at hsub
  exact ⟨hc.bddAbove.mono hsub, hc.bddBelow.mono hsub⟩

/-- Regular opens cannot separate points whose trace filters agree. -/
private theorem regular_trace {x y : Point} (hxy : x.trace ≤ y.trace)
    {U : Set Point} (ho : IsOpen U) (hy : y ∈ U) : x ∈ interior (closure U) := by
  obtain ⟨b, C, hb, hC, _, hu⟩ := mem_nhds.mp (ho.mem_nhds hy)
  refine mem_interior_iff_mem_nhds.mpr <| Filter.mem_of_superset (trace_nhds (hxy hb)) ?_
  intro z hz
  refine mem_closure_iff.mpr fun V hV hzV ↦ ?_
  obtain ⟨c, D, hc, hD, _, hv⟩ := mem_nhds.mp (hV.mem_nhds hzV)
  have := z.trace_neBot
  obtain ⟨n, hnb, hnc⟩ := Filter.nonempty_of_mem (Filter.inter_mem (show b ∈ z.trace from hz) hc)
  exact ⟨old (pure n), hv _ hnc (hD.1 _), hu _ hnb (hC.1 _)⟩

/-- Each injective sequence of principal ultrafilters has its own root. -/
private noncomputable def principalRoot (p : ℕ ↪ ℕ) :
    {a : Address // (node a).value = none} := by
  have : Infinite unitInterval := Set.infinite_coe_iff.mpr (Icc_infinite zero_lt_one)
  let e := Infinite.natEmbedding unitInterval
  let t := Tree.seq fun n ↦ Tree.leaf (pure (p n))
  have hg : t.Good :=
    ⟨⟨e, fun n ↦ e (p n), e.injective.comp p.injective,
      fun n ↦ tendsto_pure_nhds e (p n)⟩, fun _ ↦ trivial⟩
  exact ⟨(⟨t, hg⟩, []), rfl⟩

private theorem principalRoot_inj : Function.Injective (new ∘ principalRoot) := by
  intro p q h
  have ht : Tree.seq (fun n ↦ Tree.leaf (pure (p n))) =
      Tree.seq (fun n ↦ Tree.leaf (pure (q n))) :=
    congrArg (fun j ↦ j.val.1.val) (new_injective h)
  ext n
  exact Ultrafilter.pure_injective (Tree.leaf.inj (congrFun (Tree.seq.inj ht) n))

/-- All subsets of these roots are closed. No chain has a new root as a term. -/
private theorem discrete_roots :
    ∃ S : Set Point, IsClosed S ∧ IsDiscrete S ∧ Cardinal.continuum ≤ Cardinal.mk S := by
  let f (p : Equiv.Perm ℕ) := new (principalRoot p.toEmbedding)
  have hf : Function.Injective f := by
    intro p q he
    have h : p.toEmbedding = q.toEmbedding := principalRoot_inj he
    exact Equiv.ext fun n ↦ DFunLike.congr_fun h n
  have ht {S : Set Point} (hs : S ⊆ range f) : Thin S := by
    constructor
    · intro u hu
      obtain ⟨p, hp⟩ := hs hu
      exact old_ne_new u _ hp.symm
    · intro a _
      filter_upwards [tail_form a] with y hy
      intro h
      obtain ⟨p, hp⟩ := hs h
      rcases hy with ⟨u, rfl⟩ | ⟨i, rfl⟩
      · exact old_ne_new u _ hp.symm
      · have he := congrArg Prod.snd (at_eq_new (c := principalRoot p.toEmbedding) hp.symm)
        change i :: a.2 = [] at he
        cases he
  have hd : IsClosed (range f) ∧ IsDiscrete (range f) := by
    refine isClosed_and_discrete_iff.mpr fun z ↦ disjoint_principal_right.mpr ?_
    have hn : (range f \ {z})ᶜ ∈ 𝓝 z :=
      (ht sdiff_subset).nhds (fun h ↦ h.2 rfl)
    refine mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr ⟨_, hn, ?_⟩
    rintro y ⟨hy, hne⟩ hmem
    exact hy ⟨hmem, hne⟩
  refine ⟨_, hd.1, hd.2, ?_⟩
  rw [Cardinal.mk_range_eq f hf, Cardinal.mk_perm_eq_two_power,
    Cardinal.mk_nat, Cardinal.two_power_aleph0]

/-- The chains of principal points indexed by n and n+1 give distinct
endpoints. Deleting either endpoint is open, but regularization restores it. -/
private theorem not_semiregular : ¬ SemiregularSpace Point := by
  let c (k : ℕ) := principalRoot ⟨fun n ↦ n + k, fun _ _ h ↦ Nat.add_right_cancel h⟩
  have hne : new (c 0) ≠ new (c 1) := by
    intro he
    have he' : (⟨fun n ↦ n + 0, fun _ _ h ↦ Nat.add_right_cancel h⟩ : ℕ ↪ ℕ) =
        ⟨fun n ↦ n + 1, fun _ _ h ↦ Nat.add_right_cancel h⟩ := principalRoot_inj he
    exact Nat.zero_ne_one (DFunLike.congr_fun he' 0)
  have htrace : (new (c 1)).trace ≤ (new (c 0)).trace := by
    intro b hb
    change b ∈ (atTop : Filter ℕ).bind (fun n ↦ (Tree.leaf (pure (n + 0))).flt) at hb
    change b ∈ (atTop : Filter ℕ).bind (fun n ↦ (Tree.leaf (pure (n + 1))).flt)
    have h0 : ∀ᶠ n : ℕ in atTop, n ∈ b := mem_bind'.mp hb
    exact mem_bind'.mpr ((tendsto_add_atTop_nat 1).eventually h0)
  have hthin : Thin {new (c 1)} :=
    ⟨fun u ↦ old_ne_new u _, fun z _ ↦ tail_ne z _⟩
  intro h
  obtain ⟨U, hU, hx, hsub⟩ := h.isTopologicalBasis.mem_nhds_iff.mp (hthin.nhds hne)
  change interior (closure U) = U at hU
  have hopen : IsOpen U := by rw [← hU]; exact isOpen_interior
  have hy := regular_trace htrace hopen hx
  rw [hU] at hy
  exact hsub hy rfl

private theorem maximal_old (x : Point) : x ∈ range old ↔ ∀ y, y ⤳ x → y = x := by
  constructor
  · rintro ⟨u, rfl⟩ y hy
    obtain ⟨v, rfl⟩ | ⟨a, rfl⟩ := y.cases
    · exact congrArg old (specializes_iff_eq.mp (old_embedding.isInducing.specializes_iff.mp hy))
    have ht : Thin {new a} := ⟨fun v ↦ old_ne_new v a, fun b _ ↦ tail_ne b a⟩
    have ha : new a ∈ ({new a} : Set Point)ᶜ :=
      specializes_iff_pure.mp hy (ht.nhds (x := old u) (old_ne_new u a))
    exact (ha rfl).elim
  · intro hx
    have := x.trace_neBot
    obtain ⟨u, hu⟩ := Filter.exists_ultrafilter_le x.trace
    exact ⟨u, hx _ (specializes_iff_pure.mpr fun _ hU ↦ old_mem hu hU)⟩

private theorem no_finite_orbits : ¬FinitelyManyOrbitsSpace Point :=
  infinite_orbits_of_maximal_betaNat old_embedding maximal_old

end Point

/-- The witness for TBE-OP-11337 has the strongest of the five α-properties. -/
public theorem exists_alphaOne_containsBetaNat_pseudoradial :
    ∃ (X : Type) (_ : TopologicalSpace X),
      Space .one X ∧ ContainsBetaNat X ∧ Pseudo X ∧ CountablePiWeight X ∧ BaireSpace X ∧
      PseudocompactSpace X ∧ ¬ SemiregularSpace X ∧ ¬ FinitelyManyOrbitsSpace X ∧
      ∃ S : Set X, IsClosed S ∧ IsDiscrete S ∧ Cardinal.continuum ≤ Cardinal.mk S :=
  ⟨Point, inferInstance, Point.alphaOne, ⟨Point.old, Point.old_embedding⟩,
    ⟨fun _ hA ↦ Point.closed_of_chainClosed hA⟩, Point.piWeight, Point.baire,
    Point.pseudocompact, Point.not_semiregular, Point.no_finite_orbits, Point.discrete_roots⟩

end TopologyByExample.OpenProblems.Resolved.BetaNatPseudoradial
