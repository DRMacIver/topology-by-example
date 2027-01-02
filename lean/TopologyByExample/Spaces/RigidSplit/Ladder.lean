/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.RigidSplit.Swaps
public import TopologyByExample.Spaces.RigidSplit.Basic
import TopologyByExample.Spaces.RigidSplit.Moves

/-!
# A ladder of copies of a rigid compact space

Let `Split` be the compact group of sequences of integers modulo two with the points of a rigid
subgroup doubled. Take one copy of `Split` for each countable ordinal, and for each countable limit
ordinal `δ` a further point whose neighbourhoods contain almost all members of a sequence of
clopen sets. The sets lie in the copies with indices `a 0 < a 1 < ...`, where the indices converge
to `δ`, and correspond to the members of a sequence that converges to a point of `Split`.

This is a locally compact zero-dimensional Hausdorff space. Each added point has a clopen
neighbourhood homeomorphic to a clopen subset of `Split`. Therefore the space is homogeneous.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

open Set Function Filter Topology TopologyByExample.OmegaOne

namespace TopologyByExample.RigidLadder

open FanSwap RigidSplit

/-! ### Ladders -/

private theorem exists_ladder (d : {d : OmegaOne // Order.IsSuccLimit d}) :
    ∃ a : ℕ → OmegaOne, StrictMono a ∧ (∀ n, a n < d.val) ∧ ∀ b < d.val, ∃ n, b < a n := by
  let c : ℕ → OmegaOne := fun n ↦
    Nat.rec ⊥ (fun k x ↦ Order.succ (max x (enumIio d.val k))) n
  have h0 : ⊥ < d.val := bot_lt_iff_ne_bot.2 fun h ↦ d.property.not_isMin (by
    rw [h]; exact isMin_bot)
  have hlt : ∀ n, c n < d.val := fun n ↦ by
    induction n with
    | zero => exact h0
    | succ n ih => exact d.property.succ_lt (max_lt ih (enumIio_lt ⟨⊥, h0⟩ n))
  refine ⟨c, strictMono_nat_of_lt_succ fun n ↦ ?_, hlt, fun b hb ↦ ?_⟩
  · exact (le_max_left _ _).trans_lt (Order.lt_succ (max (c n) (enumIio d.val n)))
  · obtain ⟨n, hn⟩ := exists_enumIio_eq hb
    refine ⟨n + 1, ?_⟩
    rw [← hn]
    exact (le_max_right _ _).trans_lt (Order.lt_succ (max (c n) (enumIio d.val n)))

/-- The countable limit ordinals. -/
public abbrev Lim : Type := {d : OmegaOne // Order.IsSuccLimit d}

/-- A strictly increasing sequence that converges to a given limit ordinal. -/
public noncomputable def ladder (d : Lim) : ℕ → OmegaOne := (exists_ladder d).choose

public theorem ladder_strictMono (d : Lim) : StrictMono (ladder d) :=
  (exists_ladder d).choose_spec.1

public theorem ladder_lt (d : Lim) (n : ℕ) : ladder d n < d.val :=
  (exists_ladder d).choose_spec.2.1 n

public theorem exists_lt_ladder (d : Lim) {b : OmegaOne} (h : b < d.val) :
    ∃ m, ∀ n ≥ m, b < ladder d n := by
  obtain ⟨m, hm⟩ := (exists_ladder d).choose_spec.2.2 b h
  exact ⟨m, fun n hn ↦ hm.trans_le ((ladder_strictMono d).monotone hn)⟩

/-- Every ladder is eventually different from a given index. -/
public theorem ladder_ne (d : Lim) (b : OmegaOne) : ∃ m, ∀ n ≥ m, ladder d n ≠ b := by
  by_cases h : b < d.val
  · obtain ⟨m, hm⟩ := exists_lt_ladder d h
    exact ⟨m, fun n hn ↦ (hm n hn).ne'⟩
  · exact ⟨0, fun n _ h' ↦ h (h' ▸ ladder_lt d n)⟩

/-- Two ladders are almost disjoint. -/
public theorem ladder_disjoint {d e : Lim} (h : d ≠ e) :
    ∃ m, ∀ n ≥ m, ∀ k, ladder d n ≠ ladder e k := by
  rcases lt_or_gt_of_ne (Subtype.coe_injective.ne h) with h1 | h1
  · obtain ⟨k₀, hk₀⟩ := exists_lt_ladder e h1
    choose m hm using ladder_ne d
    refine ⟨(Finset.range k₀).sup fun k ↦ m (ladder e k), fun n hn k hk ↦ ?_⟩
    have hk' : k < k₀ := by
      by_contra! h2
      exact ((hk₀ k h2).trans_eq hk.symm).not_gt (ladder_lt d n)
    exact hm (ladder e k) n ((Finset.le_sup (f := fun k ↦ m (ladder e k))
      (Finset.mem_range.2 hk')).trans hn) hk
  · obtain ⟨m, hm⟩ := exists_lt_ladder d h1
    exact ⟨m, fun n hn k hk ↦ ((hm n hn).trans_eq hk).not_gt (ladder_lt e k)⟩

/-! ### A convergent sequence of clopen sets -/

/-- A sequence of disjoint clopen sets that converges to the point `base`. -/
public noncomputable def part : ℕ → Set Split := (exists_fan base).choose

public theorem fan_part : Fan base part := (exists_fan base).choose_spec.1

public theorem part_nonempty (m : ℕ) : ∃ n ≥ m, (part n).Nonempty := by
  obtain ⟨x, hx, hxb⟩ : ∃ x ∈ insert base (⋃ n ≥ m, part n), x ≠ base := by
    have h1 : (𝓝[≠] base).NeBot := neBot base
    obtain ⟨x, hx, hx'⟩ := h1.nonempty_of_mem (inter_mem_nhdsWithin _
      ((fan_part.tail m).isOpen.mem_nhds (mem_insert _ _)))
    exact ⟨x, hx', hx⟩
  obtain ⟨n, hn, hxn⟩ := mem_iUnion₂.1 (hx.resolve_left hxb)
  exact ⟨n, hn, x, hxn⟩

/-! ### The space -/

/-- Copies of `Split` indexed by the countable ordinals, and a point for each limit ordinal. -/
public abbrev Pts : Type := OmegaOne × Split ⊕ Lim

/-- The section of a set at an index. -/
@[expose] public def sec (U : Set Pts) (α : OmegaOne) : Set Split := {s | Sum.inl (α, s) ∈ U}

/-- The space: a set is open if its sections are open and it contains, with the point of a limit
ordinal, almost all of the clopen sets that converge to the point. -/
public instance : TopologicalSpace Pts where
  IsOpen U := (∀ α, IsOpen (sec U α)) ∧
    ∀ d, Sum.inr d ∈ U → ∃ m, ∀ n ≥ m, part n ⊆ sec U (ladder d n)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ ⟨0, fun _ _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV := ⟨fun α ↦ (hU.1 α).inter (hV.1 α), fun d hd ↦ by
    obtain ⟨m, hm⟩ := hU.2 d hd.1
    obtain ⟨k, hk⟩ := hV.2 d hd.2
    exact ⟨max m k, fun n hn x hx ↦
      ⟨hm n ((le_max_left _ _).trans hn) hx, hk n ((le_max_right _ _).trans hn) hx⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun α ↦ ?_, fun d ⟨U, hU, hd⟩ ↦ ?_⟩
    · have : sec (⋃₀ S) α = ⋃ U ∈ S, sec U α := by
        ext x
        simp [sec]
      rw [this]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1 α
    · obtain ⟨m, hm⟩ := (hS U hU).2 d hd
      exact ⟨m, fun n hn x hx ↦ ⟨U, hU, hm n hn hx⟩⟩

public theorem isOpen_iff {U : Set Pts} : IsOpen U ↔ (∀ α, IsOpen (sec U α)) ∧
    ∀ d, Sum.inr d ∈ U → ∃ m, ∀ n ≥ m, part n ⊆ sec U (ladder d n) := Iff.rfl

public theorem isClopen_sec {U : Set Pts} (h : IsClopen U) (α : OmegaOne) : IsClopen (sec U α) :=
  ⟨isOpen_compl_iff.1 ((isOpen_iff.1 h.isClosed.isOpen_compl).1 α), (isOpen_iff.1 h.isOpen).1 α⟩

/-- The copy of `Split` with a given index. -/
@[expose] public def inj (α : OmegaOne) (s : Split) : Pts := Sum.inl (α, s)

public theorem isOpen_image (α : OmegaOne) {V : Set Split} (hV : IsOpen V) :
    IsOpen (inj α '' V) := by
  refine isOpen_iff.2 ⟨fun β ↦ ?_, fun d ⟨s, _, h⟩ ↦ by cases h⟩
  by_cases h : β = α
  · subst h
    convert hV using 1
    ext s
    simp [sec, inj]
  · convert isOpen_empty (X := Split) using 1
    ext s
    simp [sec, inj, Ne.symm h]

public theorem inj_injective (α : OmegaOne) : Injective (inj α) := fun s t h ↦ by
  simpa [inj] using h

public theorem isOpenEmbedding_inj (α : OmegaOne) : IsOpenEmbedding (inj α) :=
  .of_continuous_injective_isOpenMap ⟨fun _ hU ↦ (isOpen_iff.1 hU).1 α⟩ (inj_injective α)
    fun _ hV ↦ isOpen_image α hV

/-- The tail of the neighbourhood of the point of a limit ordinal. -/
@[expose] public noncomputable def tail (d : Lim) (m : ℕ) : Set Pts :=
  insert (Sum.inr d) (⋃ n ≥ m, inj (ladder d n) '' part n)

public theorem inr_mem_tail {d e : Lim} {m : ℕ} : Sum.inr e ∈ tail d m ↔ e = d := by
  simp [tail, inj]

public theorem mem_sec_tail {d : Lim} {m : ℕ} {α : OmegaOne} {s : Split} :
    s ∈ sec (tail d m) α ↔ ∃ n ≥ m, s ∈ part n ∧ ladder d n = α := by
  simp only [sec, tail, inj, mem_ofPred_eq, mem_insert_iff, reduceCtorEq, mem_iUnion, mem_image,
    Sum.inl.injEq, Prod.mk.injEq, exists_eq_right_right, exists_prop, false_or]

public theorem isClopen_tail (d : Lim) (m : ℕ) : IsClopen (tail d m) := by
  refine ⟨isOpen_compl_iff.1 (isOpen_iff.2 ⟨fun α ↦ ?_, fun e he ↦ ?_⟩),
    isOpen_iff.2 ⟨fun α ↦ ?_, fun e he ↦ ?_⟩⟩
  · have h1 : IsClosed (sec (tail d m) α) := by
      by_cases h : ∃ n ≥ m, ladder d n = α
      · obtain ⟨n, hn, rfl⟩ := h
        convert (fan_part.clopen n).isClosed using 1
        ext s
        rw [mem_sec_tail]
        exact ⟨fun ⟨k, _, hs, hk⟩ ↦ (ladder_strictMono d).injective hk ▸ hs,
          fun hs ↦ ⟨n, hn, hs, rfl⟩⟩
      · convert isClosed_empty (X := Split) using 1
        refine eq_empty_iff_forall_notMem.2 fun s hs ↦ h ?_
        obtain ⟨n, hn, -, hα⟩ := mem_sec_tail.1 hs
        exact ⟨n, hn, hα⟩
    exact h1.isOpen_compl
  · obtain ⟨k, hk⟩ := ladder_disjoint (fun h ↦ he (inr_mem_tail.2 h) : e ≠ d)
    refine ⟨k, fun n hn s _ h ↦ ?_⟩
    obtain ⟨j, -, -, hj⟩ := mem_sec_tail.1 (show s ∈ sec (tail d m) (ladder e n) from h)
    exact hk n hn j hj.symm
  · have : sec (tail d m) α = ⋃ n ∈ {n | n ≥ m ∧ ladder d n = α}, part n := by
      ext s
      rw [mem_sec_tail, mem_iUnion₂]
      exact ⟨fun ⟨n, h1, h2, h3⟩ ↦ ⟨n, ⟨h1, h3⟩, h2⟩, fun ⟨n, ⟨h1, h3⟩, h2⟩ ↦ ⟨n, h1, h2, h3⟩⟩
    rw [this]
    exact isOpen_biUnion fun n _ ↦ (fan_part.clopen n).isOpen
  · obtain rfl := inr_mem_tail.1 he
    exact ⟨m, fun n hn s hs ↦ mem_sec_tail.2 ⟨n, hn, hs, rfl⟩⟩

public theorem exists_tail_subset {d : Lim} {U : Set Pts} (hU : IsOpen U)
    (hd : Sum.inr d ∈ U) : ∃ m, tail d m ⊆ U := by
  obtain ⟨m, hm⟩ := (isOpen_iff.1 hU).2 d hd
  refine ⟨m, insert_subset hd (iUnion₂_subset fun n hn ↦ ?_)⟩
  rintro _ ⟨s, hs, rfl⟩
  exact hm n hn hs

public instance : Nonempty Pts := ⟨inj ⊥ base⟩

public instance : T2Space Pts := by
  have key : ∀ (α : OmegaOne) (s : Split) (d : Lim), ∃ U V : Set Pts, IsOpen U ∧ IsOpen V ∧
      Sum.inl (α, s) ∈ U ∧ Sum.inr d ∈ V ∧ Disjoint U V := fun α s d ↦ by
    obtain ⟨m, hm⟩ := ladder_ne d α
    refine ⟨inj α '' univ, tail d m, isOpen_image α isOpen_univ, (isClopen_tail d m).isOpen,
      ⟨s, mem_univ _, rfl⟩, mem_insert _ _, disjoint_left.2 ?_⟩
    rintro _ ⟨t, -, rfl⟩ h
    obtain ⟨n, hn, -, h1⟩ := mem_sec_tail.1 (show t ∈ sec (tail d m) α from h)
    exact hm n hn h1
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases x with ⟨α, s⟩ | d <;> rcases y with ⟨β, t⟩ | e
  · by_cases h : α = β
    · subst h
      obtain ⟨U, V, hU, hV, hs, ht, hUV⟩ := t2_separation (fun h : s = t ↦ hxy (by rw [h]))
      exact ⟨_, _, isOpen_image α hU, isOpen_image α hV, ⟨s, hs, rfl⟩, ⟨t, ht, rfl⟩,
        (disjoint_image_iff (inj_injective α)).2 hUV⟩
    · refine ⟨_, _, isOpen_image α isOpen_univ, isOpen_image β isOpen_univ, ⟨s, mem_univ _, rfl⟩,
        ⟨t, mem_univ _, rfl⟩, disjoint_left.2 ?_⟩
      rintro _ ⟨u, -, rfl⟩ ⟨v, -, hv⟩
      exact h (congrArg Prod.fst (Sum.inl_injective hv)).symm
  · exact key α s e
  · obtain ⟨U, V, hU, hV, h1, h2, h3⟩ := key β t d
    exact ⟨V, U, hV, hU, h2, h1, h3.symm⟩
  · have hde : d ≠ e := fun h ↦ hxy (by rw [h])
    obtain ⟨m, hm⟩ := ladder_disjoint hde
    refine ⟨tail d m, tail e 0, (isClopen_tail d m).isOpen, (isClopen_tail e 0).isOpen,
      mem_insert _ _, mem_insert _ _, disjoint_left.2 fun x hx hx' ↦ ?_⟩
    rcases x with ⟨α, s⟩ | c
    · obtain ⟨n, hn, -, h1⟩ := mem_sec_tail.1 (show s ∈ sec (tail d m) α from hx)
      obtain ⟨k, -, -, h2⟩ := mem_sec_tail.1 (show s ∈ sec (tail e 0) α from hx')
      exact hm n hn k (h1.trans h2.symm)
    · exact hde ((inr_mem_tail.1 hx).symm.trans (inr_mem_tail.1 hx'))

public theorem isClopen_image (α : OmegaOne) {V : Set Split} (hV : IsClopen V) :
    IsClopen (inj α '' V) :=
  ⟨(hV.isClosed.isCompact.image (isOpenEmbedding_inj α).continuous).isClosed,
    isOpen_image α hV.isOpen⟩

public instance : ZeroDimensionalSpace Pts := by
  refine .of_isTopologicalBasis (u := {U | IsClopen U}) (fun _ h ↦ h)
    (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hx hU ↦ ?_)
  rcases x with ⟨α, s⟩ | d
  · obtain ⟨V, hV, hs, hVU⟩ := exists_isClopen_mem_of_isOpen ((isOpen_iff.1 hU).1 α)
      (show s ∈ sec U α from hx)
    exact ⟨_, isClopen_image α hV, ⟨s, hs, rfl⟩, by rintro _ ⟨t, ht, rfl⟩; exact hVU ht⟩
  · obtain ⟨m, hm⟩ := exists_tail_subset hU hx
    exact ⟨_, isClopen_tail d m, mem_insert _ _, hm⟩

/-! ### Charts -/

/-- The clopen subset of `Split` that is used as a chart at the added points. -/
private noncomputable def Dom : Set Split := insert base (⋃ n ≥ 0, part n)

private theorem isClopen_dom : IsClopen Dom := fan_part.tail 0

open Classical in
/-- The chart at an added point. -/
private noncomputable def chart (d : Lim) (s : Split) : Pts :=
  if h : ∃ n, s ∈ part n then inj (ladder d h.choose) s else Sum.inr d

private theorem chart_part (d : Lim) {n : ℕ} {s : Split} (h : s ∈ part n) :
    chart d s = inj (ladder d n) s := by
  have h1 : ∃ n, s ∈ part n := ⟨n, h⟩
  rw [chart, dite_eq_left h1, fan_part.disjoint _ _ _ h1.choose_spec h]

private theorem chart_base (d : Lim) : chart d base = Sum.inr d :=
  dite_eq_right fun ⟨n, h⟩ ↦ fan_part.notMem n h

private theorem image_chart (d : Lim) : chart d '' Dom = tail d 0 := by
  refine subset_antisymm ?_ (insert_subset ⟨base, mem_insert _ _, chart_base d⟩ ?_)
  · rintro _ ⟨s, rfl | hs, rfl⟩
    · rw [chart_base]; exact mem_insert _ _
    · obtain ⟨n, hn, hs⟩ := mem_iUnion₂.1 hs
      rw [chart_part d hs]
      exact Or.inr (mem_iUnion₂.2 ⟨n, hn, s, hs, rfl⟩)
  · refine iUnion₂_subset fun n hn ↦ ?_
    rintro _ ⟨s, hs, rfl⟩
    exact ⟨s, Or.inr (mem_iUnion₂.2 ⟨n, hn, hs⟩), chart_part d hs⟩

private theorem continuousOn_chart (d : Lim) : ContinuousOn (chart d) Dom := by
  rintro s (rfl | hs)
  · refine ContinuousAt.continuousWithinAt fun W hW ↦ ?_
    rw [chart_base] at hW
    obtain ⟨U, hUW, hU, hd⟩ := mem_nhds_iff.1 hW
    obtain ⟨m, hm⟩ := exists_tail_subset hU hd
    refine mem_map.2 (mem_of_superset ((fan_part.tail m).isOpen.mem_nhds (mem_insert _ _)) ?_)
    rintro s (rfl | hs)
    · exact hUW (by rw [chart_base]; exact hd)
    · obtain ⟨n, hn, hs⟩ := mem_iUnion₂.1 hs
      refine hUW (hm ?_)
      rw [chart_part d hs]
      exact Or.inr (mem_iUnion₂.2 ⟨n, hn, s, hs, rfl⟩)
  · obtain ⟨n, -, hs⟩ := mem_iUnion₂.1 hs
    refine ((isOpenEmbedding_inj (ladder d n)).continuous.continuousAt.congr ?_).continuousWithinAt
    exact mem_of_superset ((fan_part.clopen n).isOpen.mem_nhds hs) fun t ht ↦ (chart_part d ht).symm

private theorem injOn_chart (d : Lim) : InjOn (chart d) Dom := by
  rintro s (rfl | hs) t (rfl | ht) h
  · rfl
  · obtain ⟨n, -, ht⟩ := mem_iUnion₂.1 ht
    rw [chart_base, chart_part d ht] at h
    cases h
  · obtain ⟨n, -, hs⟩ := mem_iUnion₂.1 hs
    rw [chart_base, chart_part d hs] at h
    cases h
  · obtain ⟨n, -, hs⟩ := mem_iUnion₂.1 hs
    obtain ⟨m, -, ht⟩ := mem_iUnion₂.1 ht
    rw [chart_part d hs, chart_part d ht] at h
    exact congrArg Prod.snd (Sum.inl_injective h)

/-- The neighbourhood of an added point that belongs to the whole sequence is homeomorphic to the
neighbourhood of the base point that consists of the sequence of clopen sets. -/
public theorem exists_homeomorph_tail (d : Lim) :
    ∃ e : (insert base (⋃ n ≥ 0, part n) : Set Split) ≃ₜ tail d 0,
      (e ⟨base, mem_insert _ _⟩ : Pts) = Sum.inr d ∧
      ∀ n s (hs : s ∈ part n),
        (e ⟨s, .inr (mem_iUnion₂.2 ⟨n, n.zero_le, hs⟩)⟩ : Pts) = inj (ladder d n) s := by
  let f : Dom → Pts := Dom.domRestrict (chart d)
  have hf : Continuous f := continuousOn_iff_continuous_domRestrict.1 (continuousOn_chart d)
  have : CompactSpace Dom := isCompact_iff_compactSpace.1 isClopen_dom.isClosed.isCompact
  have he := hf.isClosedEmbedding ((injOn_chart d).injective)
  have hr : range f = tail d 0 := (range_domRestrict _ _).trans (image_chart d)
  exact ⟨he.toIsEmbedding.toHomeomorph.trans (.setCongr hr), chart_base d,
    fun n s hs ↦ chart_part d hs⟩

public theorem isCompact_tail (d : Lim) : IsCompact (tail d 0) := by
  rw [← image_chart]
  exact isClopen_dom.isClosed.isCompact.image_of_continuousOn (continuousOn_chart d)

public instance : LocallyCompactSpace Pts := by
  have key : ∀ x : Pts, ∃ C ∈ 𝓝 x, IsCompact C := fun x ↦ by
    rcases x with ⟨α, s⟩ | d
    · exact ⟨_, (isOpen_image α isOpen_univ).mem_nhds ⟨s, mem_univ _, rfl⟩,
        isCompact_univ.image (isOpenEmbedding_inj α).continuous⟩
    · exact ⟨_, (isClopen_tail d 0).isOpen.mem_nhds (mem_insert _ _), isCompact_tail d⟩
  have : WeaklyLocallyCompactSpace Pts := ⟨fun x ↦ by
    obtain ⟨C, hC, hC'⟩ := key x
    exact ⟨C, hC', hC⟩⟩
  infer_instance

/-! ### Homogeneity -/

/-- Two disjoint clopen copies of a clopen subset of `Split` are interchanged by a
homeomorphism. -/
private theorem exists_exchange {D : Set Split} (hD : IsClopen D) {e f : Split → Pts}
    (he : ContinuousOn e D) (hf : ContinuousOn f D) (he' : InjOn e D) (hf' : InjOn f D)
    (hoe : IsOpen (e '' D)) (hof : IsOpen (f '' D)) (hd : Disjoint (e '' D) (f '' D)) :
    ∃ h : Pts ≃ₜ Pts, (∀ s ∈ D, h (e s) = f s) ∧ (∀ s ∈ D, h (f s) = e s) ∧
      ∀ x, x ∉ e '' D → x ∉ f '' D → h x = x := by
  classical
  let k : Pts → Pts := fun x ↦ if hx : x ∈ e '' D then f hx.choose else
    if hx : x ∈ f '' D then e hx.choose else x
  have k1 : ∀ s ∈ D, k (e s) = f s := fun s hs ↦ by
    have hx : e s ∈ e '' D := ⟨s, hs, rfl⟩
    refine (dite_eq_left hx).trans ?_
    rw [he' hx.choose_spec.1 hs hx.choose_spec.2]
  have k2 : ∀ s ∈ D, k (f s) = e s := fun s hs ↦ by
    have hx : f s ∈ f '' D := ⟨s, hs, rfl⟩
    refine (dite_eq_right fun h ↦ disjoint_left.1 hd h hx).trans ((dite_eq_left hx).trans ?_)
    rw [hf' hx.choose_spec.1 hs hx.choose_spec.2]
  have k3 : ∀ x, x ∉ e '' D → x ∉ f '' D → k x = x := fun x h h' ↦
    (dite_eq_right h).trans (dite_eq_right h')
  have hinv : Involutive k := fun x ↦ by
    by_cases hx : x ∈ e '' D
    · obtain ⟨s, hs, rfl⟩ := hx
      rw [k1 s hs, k2 s hs]
    by_cases hx' : x ∈ f '' D
    · obtain ⟨s, hs, rfl⟩ := hx'
      rw [k2 s hs, k1 s hs]
    · rw [k3 x hx hx', k3 x hx hx']
  have cont : ∀ {e f : Split → Pts}, ContinuousOn e D → ContinuousOn f D → InjOn e D →
      IsOpen (e '' D) → (∀ s ∈ D, k (e s) = f s) → ∀ s ∈ D, ContinuousAt k (e s) :=
    fun {e f} he hf he' ho hk s hs ↦ by
      have : CompactSpace D := isCompact_iff_compactSpace.1 hD.isClosed.isCompact
      have h1 : IsOpenEmbedding (D.domRestrict e) := by
        refine ⟨((continuousOn_iff_continuous_domRestrict.1 he).isClosedEmbedding
          (injOn_iff_injective.1 he')).isEmbedding, ?_⟩
        rwa [range_domRestrict]
      have h2 : k ∘ D.domRestrict e = D.domRestrict f := funext fun t ↦ hk t t.property
      have h3 := h1.continuousAt_iff (g := k) (x := ⟨s, hs⟩)
      refine h3.1 ?_
      rw [h2]
      exact (continuousOn_iff_continuous_domRestrict.1 hf).continuousAt
  have hc : Continuous k := by
    refine continuous_iff_continuousAt.2 fun x ↦ ?_
    by_cases hx : x ∈ e '' D
    · obtain ⟨s, hs, rfl⟩ := hx
      exact cont he hf he' hoe k1 s hs
    by_cases hx' : x ∈ f '' D
    · obtain ⟨s, hs, rfl⟩ := hx'
      exact cont hf he hf' hof k2 s hs
    · have h1 := (hD.isClosed.isCompact.image_of_continuousOn he).isClosed.isOpen_compl
      have h2 := (hD.isClosed.isCompact.image_of_continuousOn hf).isClosed.isOpen_compl
      exact continuousAt_id.congr (mem_of_superset ((h1.inter h2).mem_nhds ⟨hx, hx'⟩)
        fun y hy ↦ (k3 y hy.1 hy.2).symm)
  exact ⟨⟨hinv.toPerm k, hc, hc⟩, k1, k2, k3⟩

/-- The image of a clopen subset of a clopen set under an injection with open image is open. -/
private theorem isOpen_image_of_subset {D D' : Set Split} {e : Split → Pts} (hD : IsClopen D)
    (hD' : IsClopen D') (hsub : D' ⊆ D) (he : ContinuousOn e D) (he' : InjOn e D)
    (ho : IsOpen (e '' D)) : IsOpen (e '' D') := by
  have h1 : e '' D' = e '' D \ e '' (D \ D') := by
    rw [← he'.image_sdiff_subset sdiff_subset, sdiff_sdiff_cancel_left hsub]
  rw [h1]
  exact ho.sdiff ((hD.diff hD').isClosed.isCompact.image_of_continuousOn
    (he.mono sdiff_subset)).isClosed

/-- Every point has arbitrarily small neighbourhoods that are copies of clopen subsets of
`Split`. -/
private theorem exists_chart (x : Pts) {U : Set Pts} (hU : U ∈ 𝓝 x) :
    ∃ (D : Set Split) (e : Split → Pts) (s : Split), IsClopen D ∧ ContinuousOn e D ∧ InjOn e D ∧
      IsOpen (e '' D) ∧ e '' D ⊆ U ∧ s ∈ D ∧ e s = x := by
  rcases x with ⟨α, s⟩ | d
  · obtain ⟨D, ⟨hD, hs⟩, hDU⟩ := (nhds_basis_isClopen s).mem_iff.1
      ((isOpenEmbedding_inj α).continuous.continuousAt.preimage_mem_nhds hU)
    exact ⟨D, inj α, s, hD, (isOpenEmbedding_inj α).continuous.continuousOn,
      (inj_injective α).injOn, isOpen_image α hD.isOpen, image_subset_iff.2 hDU, hs, rfl⟩
  · have hb : base ∈ Dom := mem_insert _ _
    have h1 : chart d ⁻¹' U ∈ 𝓝 base :=
      ((continuousOn_chart d).continuousAt (isClopen_dom.isOpen.mem_nhds hb)).preimage_mem_nhds
        ((chart_base d).symm ▸ hU)
    obtain ⟨D, ⟨hD, hs⟩, hDU⟩ := (nhds_basis_isClopen base).mem_iff.1
      (inter_mem (isClopen_dom.isOpen.mem_nhds hb) h1)
    have hsub : D ⊆ Dom := hDU.trans inter_subset_left
    refine ⟨D, chart d, base, hD, (continuousOn_chart d).mono hsub, (injOn_chart d).mono hsub,
      isOpen_image_of_subset isClopen_dom hD hsub (continuousOn_chart d) (injOn_chart d) ?_,
      image_subset_iff.2 (hDU.trans inter_subset_right), hs, chart_base d⟩
    rw [image_chart]
    exact (isClopen_tail d 0).isOpen

/-- Two different points are interchanged by a homeomorphism that moves only points of given
neighbourhoods. -/
public theorem swappable : Swappable Pts := by
  intro p q hpq U hU V hV
  obtain ⟨U', V', hU', hV', hpU, hqV, hUV⟩ := t2_separation hpq
  obtain ⟨D, e, s, hD, he, hei, heo, heU, hs, rfl⟩ :=
    exists_chart p (inter_mem hU (hU'.mem_nhds hpU))
  obtain ⟨E, f, t, hE, hf, hfi, hfo, hfV, ht, rfl⟩ :=
    exists_chart q (inter_mem hV (hV'.mem_nhds hqV))
  obtain ⟨u, hu⟩ : ∃ u : Split ≃ₜ Split, u s = t := homogeneous s t
  have hD' : IsClopen (D ∩ u ⁻¹' E) := hD.inter (hE.preimage u.continuous)
  have h1 : (f ∘ u) '' (D ∩ u ⁻¹' E) = f '' (u '' D ∩ E) := by
    rw [image_comp, image_inter_preimage]
  have hsub : (f ∘ u) '' (D ∩ u ⁻¹' E) ⊆ f '' E := h1 ▸ image_mono inter_subset_right
  have hsub' : e '' (D ∩ u ⁻¹' E) ⊆ e '' D := image_mono inter_subset_left
  obtain ⟨h, h2, h3, h4⟩ := exists_exchange (f := f ∘ u) hD' (he.mono inter_subset_left)
    (hf.comp u.continuous.continuousOn fun x hx ↦ hx.2) (hei.mono inter_subset_left)
    (fun x hx y hy hxy ↦ u.injective (hfi hx.2 hy.2 hxy))
    (isOpen_image_of_subset hD hD' inter_subset_left he hei heo) (by
      rw [h1]
      exact isOpen_image_of_subset hE
        (IsClopen.inter ⟨u.isClosedMap _ hD.isClosed, u.isOpenMap _ hD.isOpen⟩ hE)
        inter_subset_right hf hfi hfo)
    (hUV.mono ((hsub'.trans heU).trans inter_subset_right)
      ((hsub.trans hfV).trans inter_subset_right))
  have hsD : s ∈ D ∩ u ⁻¹' E := ⟨hs, show u s ∈ E from hu.symm ▸ ht⟩
  have hst : (f ∘ u) s = f t := congrArg f hu
  refine ⟨h, (h2 s hsD).trans hst, (congrArg h hst.symm).trans (h3 s hsD), fun x ↦ ?_⟩
  by_cases hx : x ∈ e '' (D ∩ u ⁻¹' E)
  · obtain ⟨y, hy, rfl⟩ := hx
    exact .inr (.inl ⟨(heU (hsub' ⟨y, hy, rfl⟩)).1, h2 y hy ▸ (hfV (hsub ⟨y, hy, rfl⟩)).1⟩)
  by_cases hx' : x ∈ (f ∘ u) '' (D ∩ u ⁻¹' E)
  · obtain ⟨y, hy, rfl⟩ := hx'
    exact .inr (.inr ⟨(hfV (hsub ⟨y, hy, rfl⟩)).1, h3 y hy ▸ (heU (hsub' ⟨y, hy, rfl⟩)).1⟩)
  · exact .inl (h4 x hx hx')

/-- The space is homogeneous. -/
public theorem exists_homeomorph (x y : Pts) : ∃ h : Pts ≃ₜ Pts, h x = y := by
  obtain ⟨h, h1, -⟩ := swappable.exists_move isOpen_univ (mem_univ x) (mem_univ y)
  exact ⟨h, h1⟩

end TopologyByExample.RigidLadder
