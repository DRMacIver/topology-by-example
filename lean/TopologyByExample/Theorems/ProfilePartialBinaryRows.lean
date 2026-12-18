/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeparableLevelsConnected
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Further properties of the space of partial binary rows

A point of the lowest ordinary level has a countable neighbourhood: a single defined bit equal
to one at that level forces the level to be the lowest one, and no boundary or edited points live
there. A point of the first ordinary level of a later block has no countable neighbourhood:
every neighbourhood contains uncountably many finite changes of one row at a lower boundary
level. Hence the space is neither locally countable, homogeneous nor countable dense
homogeneous, and so not uniquely homogeneous.

The space is Hausdorff, since two distinct points differ on a coordinate above both. It is
not regular: every closed neighbourhood of a lowest ordinary point meets the initial boundary
points, where the coordinate cutting out a small neighbourhood is undefined. It is semiregular,
its basic open sets being regular open. It is not first countable, has no countable π-base, has
an uncountable discrete subspace, and has a base of size at most the continuum.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Cardinal
open TopologyByExample.HomeoGroups

namespace TopologyByExample.SeparableLevels

/-- Each point of the lowest ordinary level has a countable open neighbourhood. -/
theorem exists_countable_open (n : ℕ) :
    ∃ U : Set Point, IsOpen U ∧ base ⊥ n ∈ U ∧ U.Countable := by
  classical
  let k : Key := (ordinary ⊥, n)
  let i : Coord := (⊥, Sum.inl (k, k))
  have hb : bit (base ⊥ n) i = true := by
    have : table.row k.1 i k.2 = true := table.pos k k ⊥ trivial
    simpa [bit, base, plain, level, rank, k, i] using this
  refine ⟨box {i} (bit (base ⊥ n)), open_box (finite_singleton i) _, ?_, ?_⟩
  · intro j hj
    rw [mem_singleton_iff.mp hj]
    exact ⟨fun h ↦ by simp [edge, base, plain, border] at h, rfl⟩
  refine (countable_range (base ⊥)).mono fun y hy ↦ ?_
  have h1 := hy i rfl
  have hl : level y ≤ ⊥ := by
    by_contra h
    have := bit_below (x := y) (i := i) (not_le.mp h)
    rw [h1.2, hb] at this
    exact absurd this (by decide)
  have hl' : level y = ⊥ := le_bot_iff.mp hl
  obtain ⟨⟨t, n'⟩, ed, fin, valid⟩ := y
  rcases t with l | a | a
  · have hed : ed = ∅ := eq_empty_of_forall_notMem fun e he ↦ (valid e he).1
    have hlb : l = ⊥ := hl'
    subst hed hlb
    exact ⟨n', rfl⟩
  · exact absurd ⟨hl', trivial⟩ h1.1
  · exfalso
    have : stage a (n' + 1) ≤ ⊥ := hl
    exact absurd (lt_of_lt_of_le (Prod.Lex.right a (Nat.succ_pos n') : stage a 0 < stage a (n' + 1))
      this) (not_lt.mpr bot_le)


/-- Finite changes of a sample row at a boundary level not mentioned by `F`, with one more
change at a coordinate `j` outside `F`. -/
private def edited (m : ℕ) (F : Set Coord) (hF : F.Finite) (p : Coord → Bool) (j : Coord)
    (hj : stage ⊥ (m + 1) < j.1) : Point :=
  open Classical in
  ⟨(samples ⊥, m), {i ∈ F | stage ⊥ (m + 1) < i.1 ∧ table.row (samples ⊥) i m ≠ p i} ∪ {j},
    (hF.sep _).union (finite_singleton j), fun i hi ↦ by
      rcases hi with hi | hi
      · exact ⟨trivial, hi.2.1⟩
      · exact ⟨trivial, (mem_singleton_iff.mp hi) ▸ hj⟩⟩

private theorem edited_mem {m : ℕ} {F : Set Coord} {hF : F.Finite} {p : Coord → Bool}
    {j : Coord} {hj : stage ⊥ (m + 1) < j.1} (hjF : j ∉ F)
    (hlev : ∀ i ∈ F, i.1 ≠ stage ⊥ (m + 1))
    (hz : ∀ i ∈ F, i.1 < stage ⊥ (m + 1) → p i = false) :
    edited m F hF p j hj ∈ box F p := by
  classical
  intro i hi
  have hlv : level (edited m F hF p j hj) = stage ⊥ (m + 1) := rfl
  refine ⟨fun he ↦ hlev i hi (he.1.symm.trans hlv), ?_⟩
  rcases lt_or_gt_of_ne (hlev i hi) with h | h
  · rw [bit_below (x := edited m F hF p j hj) (by rw [hlv]; exact h), hz i hi h]
  · have hne : i ≠ j := fun e ↦ hjF (e ▸ hi)
    have hn : ¬ i.1 < level (edited m F hF p j hj) := by rw [hlv]; exact h.not_gt
    have hmem : i ∈ (edited m F hF p j hj).edits ↔ table.row (samples ⊥) i m ≠ p i := by
      simp [edited, hne, hi, h]
    simp only [bit, hn, ite_false]
    change (if i ∈ (edited m F hF p j hj).edits then !table.row (samples ⊥) i m
      else table.row (samples ⊥) i m) = p i
    split_ifs with h1
    · have := hmem.mp h1
      revert this
      cases h₁ : table.row (samples ⊥) i m <;> cases h₂ : p i <;> simp
    · have := not_not.mp (mt hmem.mpr h1)
      exact this

/-- No box around a point of a later block is countable. -/
theorem not_countable_box {a : OmegaOne} (ha : ⊥ < a) {F : Set Coord} (hF : F.Finite)
    {p : Coord → Bool} (hz : ∀ i ∈ F, i.1 < stage a 0 → p i = false) :
    ¬ (box F p).Countable := by
  classical
  intro hc
  obtain ⟨m, hm⟩ : ∃ m : ℕ, stage ⊥ (m + 1) ∉ (fun i : Coord ↦ i.1) '' F := by
    have hinj : Injective fun m : ℕ ↦ stage ⊥ (m + 1) := fun m n h ↦ by
      have := congrArg (fun l : Level ↦ (ofLex l).2) h
      simpa [stage] using this
    have := ((hF.image fun i : Coord ↦ i.1).preimage hinj.injOn)
    obtain ⟨m, hm⟩ := this.infinite_compl.nonempty
    exact ⟨m, hm⟩
  have hk : ∀ s : Set ℕ, stage ⊥ (m + 1) < ((stage a 0, Sum.inr s) : Coord).1 := fun s ↦
    Prod.Lex.left _ _ ha
  let x : Set ℕ → Point := fun s ↦ edited m F hF p (stage a 0, Sum.inr s) (hk s)
  have hjinj : Injective fun s : Set ℕ ↦ ((stage a 0, Sum.inr s) : Coord) := fun s t h ↦
    Sum.inr.inj (congrArg Prod.snd h)
  have hfin : {s : Set ℕ | ((stage a 0, Sum.inr s) : Coord) ∈ F}.Finite :=
    hF.preimage hjinj.injOn
  have hmem : ∀ s ∈ {s : Set ℕ | ((stage a 0, Sum.inr s) : Coord) ∈ F}ᶜ, x s ∈ box F p :=
    fun s hs ↦ edited_mem hs (fun i hi he ↦ hm ⟨i, hi, he⟩) fun i hi h ↦
      hz i hi (h.trans (Prod.Lex.left _ _ ha))
  have hxinj : InjOn x {s : Set ℕ | ((stage a 0, Sum.inr s) : Coord) ∈ F}ᶜ := by
    intro s hs t ht h
    have : ((stage a 0, Sum.inr s) : Coord) ∈ (x t).edits := by
      rw [← h]
      simp [x, edited]
    simp only [x, edited, mem_union, mem_ofPred_eq, mem_singleton_iff] at this
    rcases this with h' | h'
    · exact absurd h'.1 hs
    · exact Sum.inr.inj (congrArg Prod.snd h')
  have hcs : ({s : Set ℕ | ((stage a 0, Sum.inr s) : Coord) ∈ F}ᶜ).Countable :=
    Set.MapsTo.countable_of_injOn hmem hxinj hc
  have hall : (univ : Set (Set ℕ)).Countable := by
    have := hcs.union hfin.countable
    rwa [compl_union_self] at this
  have := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp hall)
  rw [Cardinal.mk_set, Cardinal.mk_nat] at this
  exact Cardinal.aleph0_lt_continuum.not_ge (by simpa using this)

/-- A point of the first ordinary level of a later block has no countable neighbourhood. -/
theorem not_countable_nhds {a : OmegaOne} (ha : ⊥ < a) {V : Set Point}
    (hV : V ∈ 𝓝 (base (stage a 0) 0)) : ¬ V.Countable := by
  intro hc
  obtain ⟨U, hUV, hU, hzU⟩ := mem_nhds_iff.mp hV
  obtain ⟨F, hF, p, hzb, hsub⟩ := box_inside hU hzU
  refine not_countable_box ha hF (fun i hi hl ↦ ?_) (hc.mono (hsub.trans hUV))
  exact ((hzb i hi).2.symm.trans (bit_below hl))

/-- The space of partial binary rows is not locally countable. -/
theorem not_locallyCountableSpace : ¬ LocallyCountableSpace Point := by
  intro h
  obtain ⟨a, ha⟩ := exists_gt (⊥ : OmegaOne)
  obtain ⟨V, hV, hc⟩ := h.out (base (stage a 0) 0)
  exact not_countable_nhds ha hV hc

/-- The space of partial binary rows is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace Point := by
  intro h
  obtain ⟨a, ha⟩ := exists_gt (⊥ : OmegaOne)
  obtain ⟨U, hU, hxU, hc⟩ := exists_countable_open 0
  obtain ⟨f, hf⟩ := h.out (base ⊥ 0) (base (stage a 0) 0)
  refine not_countable_nhds ha (V := f '' U) ?_ (hc.image f)
  exact (f.isOpenMap U hU).mem_nhds ⟨_, hxU, hf⟩

/-- The space of partial binary rows is not uniquely homogeneous. -/
theorem not_uniquelyHomogeneousSpace : ¬ UniquelyHomogeneousSpace Point := fun _ ↦
  not_homogeneousSpace uniquelyHomogeneous_homogeneous

/-- Distinct points differ on a coordinate lying above both of them. -/
theorem exists_separating_coord {x y : Point} (hxy : x ≠ y) :
    ∃ i : Coord, level x < i.1 ∧ level y < i.1 ∧ bit x i ≠ bit y i := by
  classical
  by_cases hk : x.key = y.key
  · have hed : x.edits ≠ y.edits := fun h ↦ hxy (Point.ext hk h)
    have hl : level x = level y := by unfold level; rw [hk]
    obtain ⟨i, hi⟩ : ∃ i, ¬ (i ∈ x.edits ↔ i ∈ y.edits) := by
      by_contra h
      exact hed (Set.ext fun i ↦ of_not_not fun h' ↦ h ⟨i, h'⟩)
    have hbx (h : level x < i.1) : bit x i = (if i ∈ x.edits then !table.row x.key.1 i x.key.2
        else table.row x.key.1 i x.key.2) := by simp [bit, h.not_gt]
    have hby (h : level y < i.1) : bit y i = (if i ∈ y.edits then !table.row y.key.1 i y.key.2
        else table.row y.key.1 i x.key.2) := by simp [bit, h.not_gt, hk]
    have hx : level x < i.1 ∨ level y < i.1 := by
      by_cases hix : i ∈ x.edits
      · exact .inl (x.valid i hix).2
      · exact .inr (y.valid i (by tauto)).2
    have hx' : level x < i.1 := by
      rcases hx with h | h
      · exact h
      · exact hl ▸ h
    have hy' : level y < i.1 := hl ▸ hx'
    refine ⟨i, hx', hy', ?_⟩
    rw [hbx hx', hby hy', hk]
    by_cases hix : i ∈ x.edits
    · have : i ∉ y.edits := fun h ↦ hi ⟨fun _ ↦ h, fun _ ↦ hix⟩
      simp only [hix, this, ite_true, ite_false]
      cases table.row y.key.1 i y.key.2 <;> simp
    · have : i ∈ y.edits := by tauto
      simp only [hix, this, ite_true, ite_false]
      cases table.row y.key.1 i y.key.2 <;> simp
  · obtain ⟨a, ha⟩ := bound_coords (x.finite.union y.finite).countable
    obtain ⟨b, hb⟩ := exists_gt (max (max (level x) (level y)) (stage a 0))
    let i : Coord := (b, Sum.inl (x.key, y.key))
    have h1 : level x < i.1 := lt_of_le_of_lt ((le_max_left _ _).trans (le_max_left _ _)) hb
    have h2 : level y < i.1 := lt_of_le_of_lt ((le_max_right _ _).trans (le_max_left _ _)) hb
    have hne : i ∉ x.edits ∪ y.edits :=
      fun hi ↦ (ha i hi).not_ge ((le_max_right _ _).trans hb.le)
    refine ⟨i, h1, h2, ?_⟩
    rw [bit_above h1 (fun hi ↦ hne (.inl hi)), bit_above h2 (fun hi ↦ hne (.inr hi)),
      table.pos _ _ _ (active_above h1), table.neg _ _ _ (Ne.symm hk) (active_above h2)]
    decide

/-- The space of partial binary rows is Hausdorff. -/
theorem t2Space : T2Space Point := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨i, h1, h2, h3⟩ := exists_separating_coord hxy
  refine ⟨box {i} (bit x), box {i} (bit y), open_box (finite_singleton i) _,
    open_box (finite_singleton i) _, ?_, ?_, ?_⟩
  · intro j hj
    rw [mem_singleton_iff.mp hj]
    exact ⟨fun he ↦ h1.ne he.1, rfl⟩
  · intro j hj
    rw [mem_singleton_iff.mp hj]
    exact ⟨fun he ↦ h2.ne he.1, rfl⟩
  · rw [disjoint_left]
    intro z hz hz'
    exact h3 ((hz i rfl).2.symm.trans (hz' i rfl).2)

private theorem not_countable_set_nat : ¬ Countable (Set ℕ) := by
  intro h
  have := Cardinal.mk_le_aleph0_iff.mpr h
  rw [Cardinal.mk_set, Cardinal.mk_nat] at this
  exact Cardinal.aleph0_lt_continuum.not_ge (by simpa using this)

private theorem coord_inj : Injective fun s : Set ℕ ↦ ((⊥, Sum.inr s) : Coord) := fun _ _ h ↦
  Sum.inr.inj (congrArg Prod.snd h)

/-- The coordinate used to cut out a neighbourhood of the lowest ordinary point. -/
private def lowCoord : Coord := (⊥, Sum.inl ((ordinary ⊥, 0), (ordinary ⊥, 0)))

private theorem base_mem_box (l : Level) (n : ℕ) (F : Set Coord) :
    base l n ∈ box F (bit (base l n)) := fun _ _ ↦ ⟨fun he ↦ by
  simp [edge, base, plain, border] at he, rfl⟩

/-- The space of partial binary rows is not regular. -/
theorem not_regularSpace : ¬ RegularSpace Point := by
  classical
  intro h
  let x : Point := base ⊥ 0
  let U : Set Point := box {lowCoord} (bit x)
  have hxU : U ∈ 𝓝 x := (open_box (finite_singleton _) _).mem_nhds (base_mem_box _ _ _)
  obtain ⟨s, ⟨hs, hsc⟩, hsU⟩ := (closed_nhds_basis x).mem_iff.mp hxU
  obtain ⟨V, hVs, hV, hxV⟩ := mem_nhds_iff.mp hs
  obtain ⟨F, hF, p, hxb, hFV⟩ := box_inside hV hxV
  obtain ⟨w, hwe, hwb⟩ := edge_fill ⊥ (hF.sep fun i ↦ ⊥ < i.1) p (fun i hi ↦ hi.2)
  have hw : w ∈ closure V := by
    rw [mem_closure_iff]
    intro O hO hwO
    obtain ⟨G, hG, q, hwq, hGO⟩ := box_inside hO hwO
    have hgt (i : Coord) (hi : i ∈ G) : ⊥ < i.1 :=
      bot_lt_iff_ne_bot.mpr fun he ↦ (hwq i hi).1 ⟨hwe.1.trans he.symm, hwe.2⟩
    let r : Coord → Bool := fun i ↦ if i ∈ F then p i else q i
    have hr (i : Coord) (hi : i ∈ G) : r i = q i := by
      by_cases hiF : i ∈ F
      · exact (ite_eq_left hiF).trans
          ((hwb i ⟨hiF, hgt i hi⟩).2.symm.trans (hwq i hi).2)
      · exact ite_eq_right hiF
    obtain ⟨n, hn⟩ := base_fill ⊥ (hF.union hG) (p := r) (fun i _ hl ↦ (not_lt_bot hl).elim)
    refine ⟨base ⊥ n, hGO fun i hi ↦ ⟨(hn i (.inr hi)).1, (hn i (.inr hi)).2.trans (hr i hi)⟩,
      hFV fun i hi ↦ ⟨(hn i (.inl hi)).1, (hn i (.inl hi)).2.trans (ite_eq_left hi)⟩⟩
  have hwU := hsU (hsc.closure_subset_iff.mpr hVs hw)
  exact (hwU lowCoord rfl).1 ⟨hwe.1, hwe.2⟩

/-- A neighbourhood base of a point cannot be countable: it would miss all but countably
many coordinates. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Point := by
  classical
  intro h
  let x : Point := base ⊥ 0
  obtain ⟨u, hu⟩ := (𝓝 x).exists_antitone_basis
  choose F hF p hxb hsub using fun n ↦ box_inside (isOpen_interior (s := u n))
    (mem_interior_iff_mem_nhds.mpr (hu.mem n))
  have hcount : (⋃ n, F n).Countable := countable_iUnion fun n ↦ (hF n).countable
  obtain ⟨j, hj⟩ : ∃ j : Coord, j ∉ ⋃ n, F n := by
    by_contra hall
    push Not at hall
    have : Countable Coord := countable_univ_iff.mp (hcount.mono fun j _ ↦ hall j)
    exact not_countable_set_nat (coord_inj.countable)
  have hW : box {j} (bit x) ∈ 𝓝 x :=
    (open_box (finite_singleton _) _).mem_nhds (base_mem_box _ _ _)
  obtain ⟨n, -, hn⟩ := hu.toHasBasis.mem_iff.mp hW
  have hjn : j ∉ F n := fun hjF ↦ hj (mem_iUnion.mpr ⟨n, hjF⟩)
  let r : Coord → Bool := fun i ↦ if i = j then !bit x j else p n i
  obtain ⟨m, hm⟩ := base_fill ⊥ ((hF n).insert j) (p := r) fun i _ hl ↦ (not_lt_bot hl).elim
  have hy : base ⊥ m ∈ box (F n) (p n) := fun i hi ↦
    ⟨(hm i (mem_insert_of_mem _ hi)).1, (hm i (mem_insert_of_mem _ hi)).2.trans
      (ite_eq_right fun e ↦ hjn (by rwa [e] at hi))⟩
  have h1 := (hn ((interior_subset (hsub n hy)))) j rfl
  have h2 := (hm j (mem_insert _ _)).2
  simp only [r, ite_true] at h2
  rw [h2] at h1
  exact absurd h1.2 (by cases bit x j <;> decide)

/-- Single changes of one sample row give an uncountable discrete subspace. -/
theorem not_countableSpread : ¬ CountableSpread Point := by
  classical
  intro h
  obtain ⟨a, ha⟩ := exists_gt (⊥ : OmegaOne)
  have hk (s : Set ℕ) : stage ⊥ (0 + 1) < ((stage a 0, Sum.inr s) : Coord).1 :=
    Prod.Lex.left _ _ ha
  let j (s : Set ℕ) : Coord := (stage a 0, Sum.inr s)
  let y (s : Set ℕ) : Point := edited 0 ∅ finite_empty (fun _ ↦ false) (j s) (hk s)
  have hbit (s t : Set ℕ) : bit (y s) (j t) =
      if t = s then !table.row (samples ⊥) (j t) 0 else table.row (samples ⊥) (j t) 0 := by
    have hl : ¬ (j t).1 < level (y s) := not_lt.mpr (hk t).le
    have he : (y s).edits = {j s} := by simp [y, edited]
    have hjj : j t ∈ ({j s} : Set Coord) ↔ t = s := by
      rw [mem_singleton_iff]
      exact ⟨fun h ↦ Sum.inr.inj (congrArg Prod.snd h), fun h ↦ by rw [h]⟩
    simp only [bit, hl, ite_false, he, hjj]
    rfl
  have := CountableSpread.countable_index (X := Point) y
    (fun s ↦ box {j s} (bit (y s))) (fun s ↦ open_box (finite_singleton _) _) (fun s t ↦ by
      constructor
      · intro ht
        have h1 := (ht (j s) rfl).2
        rw [hbit, hbit] at h1
        by_contra hne
        have h2 : ¬ s = t := hne
        simp only [h2, ite_false, ite_true] at h1
        cases table.row (samples ⊥) (j s) 0 <;> simp_all
      · intro e
        subst e
        exact fun i hi ↦ by
          rw [mem_singleton_iff.mp hi]
          exact ⟨fun he ↦ (hk s).ne he.1, rfl⟩)
  exact not_countable_set_nat this

/-- The space of partial binary rows has no countable π-base. -/
theorem not_countablePiWeight : ¬ CountablePiWeight Point := by
  classical
  rintro ⟨B, ⟨hB, hπ⟩, hc⟩
  have hbox (U : B) : ∃ F : Set Coord, F.Finite ∧ ∃ p, box F p ⊆ U.val := by
    obtain ⟨x, hx⟩ := (hB U.val U.property).2
    obtain ⟨F, hF, p, -, hs⟩ := box_inside (hB U.val U.property).1 hx
    exact ⟨F, hF, p, hs⟩
  choose F hF p hp using hbox
  have : Countable B := hc.to_subtype
  have hcount : (⋃ U : B, F U).Countable := countable_iUnion fun U ↦ (hF U).countable
  obtain ⟨j, hj⟩ : ∃ j : Coord, j ∉ ⋃ U : B, F U := by
    by_contra hall
    push Not at hall
    have : Countable Coord := countable_univ_iff.mp (hcount.mono fun j _ ↦ hall j)
    exact not_countable_set_nat (coord_inj.countable)
  let V : Set Point := box {j} fun _ ↦ true
  have hV : IsOpen V := open_box (finite_singleton _) _
  obtain ⟨m, hm⟩ := base_fill ⊥ (finite_singleton j) (p := fun _ ↦ true)
    fun i _ hl ↦ (not_lt_bot hl).elim
  obtain ⟨U, hU, hUV⟩ := hπ V hV ⟨base ⊥ m, hm⟩
  let r : Coord → Bool := fun i ↦ if i = j then false else p ⟨U, hU⟩ i
  obtain ⟨n, hn⟩ := base_fill ⊥ ((hF ⟨U, hU⟩).insert j) (p := r)
    fun i _ hl ↦ (not_lt_bot hl).elim
  have hjn : j ∉ F ⟨U, hU⟩ := fun h ↦ hj (mem_iUnion.mpr ⟨⟨U, hU⟩, h⟩)
  have hy : base ⊥ n ∈ box (F ⟨U, hU⟩) (p ⟨U, hU⟩) := fun i hi ↦
    ⟨(hn i (mem_insert_of_mem _ hi)).1, (hn i (mem_insert_of_mem _ hi)).2.trans
      (ite_eq_right fun e ↦ hjn (by rwa [e] at hi))⟩
  have h1 := (hUV (hp ⟨U, hU⟩ hy)) j rfl
  have h2 := (hn j (mem_insert _ _)).2
  simp only [r, ite_true] at h2
  rw [h2] at h1
  exact absurd h1.2 (by simp)

/-- The coordinates have cardinality at most the continuum. -/
theorem mk_coord_le : #Coord ≤ 𝔠 := by
  have small_prod {α β : Type} (ha : #α ≤ 𝔠) (hb : #β ≤ 𝔠) : #(α × β) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' ha hb).trans_eq continuum_mul_self
  have small_sum {α β : Type} (ha : #α ≤ 𝔠) (hb : #β ≤ 𝔠) : #(α ⊕ β) ≤ 𝔠 := by
    rw [mk_sum, lift_id, lift_id]
    exact (add_le_add ha hb).trans_eq continuum_add_self
  have hω : #OmegaOne ≤ 𝔠 := OrdinalCardinalities.omegaOne.trans_le aleph_one_le_continuum
  have hn : #ℕ ≤ 𝔠 := mk_nat.trans_le aleph0_le_continuum
  have hl : #Level ≤ 𝔠 := by
    rw [Cardinal.mk_congr (ofLex : Level ≃ OmegaOne × ℕ)]
    exact small_prod hω hn
  have hk := small_prod (small_sum hl (small_sum hω hω)) hn
  exact small_prod hl (small_sum (small_prod hk hk) (by rw [mk_set, mk_nat, two_power_aleph0]))

/-- The finite boxes form a base of cardinality at most the continuum. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Point := by
  classical
  let f : Finset (Coord × Bool) → Set Point := fun S ↦
    {x | ∀ e ∈ S, ¬ edge e.1.1 x ∧ bit x e.1 = e.2}
  refine ⟨range f, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ ⟨S, rfl⟩ x hx
    refine ⟨((S.image Prod.fst : Finset Coord) : Set Coord), Finset.finite_toSet _, bit x, ?_, ?_⟩
    · intro i hi
      obtain ⟨e, he, rfl⟩ := Finset.mem_image.mp hi
      exact ⟨(hx e he).1, rfl⟩
    · intro y hy e he
      have := hy e.1 (Finset.mem_coe.mpr (Finset.mem_image_of_mem _ he))
      exact ⟨this.1, this.2.trans (hx e he).2⟩
  · intro x V hxV hV
    obtain ⟨F, hF, p, hxb, hsub⟩ := box_inside hV hxV
    refine ⟨f (hF.toFinset.image fun i ↦ (i, p i)), ⟨_, rfl⟩, ?_, ?_⟩
    · intro e he
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp he
      exact hxb i (hF.mem_toFinset.mp hi)
    · intro y hy
      refine hsub fun i hi ↦ hy (i, p i) (Finset.mem_image.mpr ⟨i, hF.mem_toFinset.mpr hi, rfl⟩)
  · calc #(range f) ≤ #(Finset (Coord × Bool)) := mk_range_le
      _ = #(Coord × Bool) := mk_finset_of_infinite _
      _ ≤ 𝔠 := by
        rw [mk_prod, lift_id, lift_id, mk_bool]
        exact ((mul_le_mul' mk_coord_le (nat_lt_continuum 2).le).trans_eq
          continuum_mul_self)

/-- The space of partial binary rows is not countable dense homogeneous: a countable dense set
may contain a point without a countable neighbourhood. -/
theorem not_countableDenseHomogeneousSpace : ¬ CountableDenseHomogeneousSpace Point := by
  intro h
  obtain ⟨a, ha⟩ := exists_gt (⊥ : OmegaOne)
  have hd : Dense (range (base ⊥)) := by
    refine dense_iff_inter_open.mpr ?_
    rintro U hU ⟨x, hx⟩
    obtain ⟨F, hf, p, -, hsub⟩ := box_inside hU hx
    obtain ⟨n, hn⟩ := base_fill ⊥ (p := p) hf (fun _ _ h ↦ (not_lt_bot h).elim)
    exact ⟨_, hsub hn, mem_range_self n⟩
  obtain ⟨f, hf⟩ := h.out (range (base ⊥)) (insert (base (stage a 0) 0) (range (base ⊥)))
    (countable_range _) hd ((countable_range _).insert _) (hd.mono (subset_insert _ _))
  have hz : base (stage a 0) 0 ∈ f '' range (base ⊥) := hf ▸ mem_insert _ _
  obtain ⟨_, ⟨n, rfl⟩, hfn⟩ := hz
  obtain ⟨U, hU, hxU, hc⟩ := exists_countable_open n
  refine not_countable_nhds ha (V := f '' U) ?_ (hc.image f)
  exact (f.isOpenMap U hU).mem_nhds ⟨_, hxU, hfn⟩

private theorem interior_closure_box_subset {F : Set Coord} (p : Coord → Bool) :
    interior (closure (box F p)) ⊆ box F p := by
  classical
  intro w hw i hi
  have hcl : w ∈ closure (box F p) := interior_subset hw
  by_cases he : edge i.1 w
  · exfalso
    obtain ⟨O, hOs, hO, hwO⟩ := mem_interior.mp hw
    obtain ⟨G, hG, q, hwq, hGO⟩ := box_inside hO hwO
    have hiG : i ∉ G := fun h ↦ (hwq i h).1 he
    let r : Coord → Bool := fun g ↦ if g = i then !p i else q g
    obtain ⟨n, hn⟩ := base_fill ⊥ (hG.insert i) (p := r) fun _ _ hl ↦ (not_lt_bot hl).elim
    have hy : base ⊥ n ∈ closure (box F p) := hOs (hGO fun g hg ↦ by
      have hgi : g ≠ i := fun e ↦ hiG (e ▸ hg)
      exact ⟨(hn g (mem_insert_of_mem _ hg)).1,
        (hn g (mem_insert_of_mem _ hg)).2.trans (ite_eq_right hgi)⟩)
    have h1 := (hn i (mem_insert _ _)).2
    simp only [r, ite_true] at h1
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hy (box {i} (bit (base ⊥ n)))
      (open_box (finite_singleton _) _) (base_mem_box _ _ _)
    have := (hz2 i hi).2
    have h2 := (hz1 i rfl).2
    rw [this, h1] at h2
    exact absurd h2 (by cases p i <;> decide)
  · refine ⟨he, ?_⟩
    by_contra hne
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hcl (box {i} (bit w))
      (open_box (finite_singleton _) _) (fun j hj ↦ by
        rw [mem_singleton_iff.mp hj]
        exact ⟨he, rfl⟩)
    exact hne ((hz1 i rfl).2.symm.trans (hz2 i hi).2)

/-- The space of partial binary rows is semiregular: every basic open set is regular open. -/
theorem semiregularSpace : SemiregularSpace Point := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · intro u hu
    rw [← hu]
    exact isOpen_interior
  · intro x u hxu hu
    obtain ⟨F, hF, p, hxb, hsub⟩ := box_inside hu hxu
    refine ⟨box F p, subset_antisymm (interior_closure_box_subset p)
      (interior_maximal subset_closure (open_box hF p)), hxb, hsub⟩

end TopologyByExample.SeparableLevels
