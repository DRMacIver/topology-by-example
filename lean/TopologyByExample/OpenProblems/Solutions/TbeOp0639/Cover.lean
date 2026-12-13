/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0639.Selection

/-!
# Covering finite tuples of levels

The order compactification of the set of levels gives a finite cover at each precision.
To cover a tuple with some entries at the end, fix its other entries. A diagonal argument
makes the neighbourhood of those entries and the threshold on the column limits uniform.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Order
open scoped Cardinal
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0639

open X

/-- For intervals ending at arbitrarily prescribed levels, keep one lower bound and one
parameter while letting the right endpoint increase. -/
theorem uniform_intervals {D : Type} (hD : #D < CardinalCharacteristics.boundingNumber)
    (P : D → Index → Index → Prop)
    (hmono : ∀ d a b a' b', P d a b → a ≤ a' → b' ≤ b → P d a' b')
    (h : ∀ b : Index, ⊥ < b → ∃ d a, a < b ∧ P d a b) :
    ∃ d a, ∀ b, P d a b := by
  by_contra! hc
  choose f hf using hc
  choose u hu using fun a => bound hD fun d => f d a
  let v : ℕ → Index := fun n => Nat.rec ⊥ (fun _ x => max (succ x) (u x)) n
  have hv (n : ℕ) : v n < v (n+1) := (lt_succ _).trans_le (le_max_left _ _)
  have huv (n : ℕ) : u (v n) ≤ v (n+1) := le_max_right _ _
  obtain ⟨b, hb⟩ := sequence_sup v
  obtain ⟨d, a, hab, hp⟩ := h b ((hv 0).trans_le (hb.1 (mem_range_self 1)))
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (lt_isLUB_iff hb).mp hab
  exact hf d (v n) (hmono d a b _ _ hp hn.le
    ((hu _ d).le.trans ((huv n).trans (hb.1 (mem_range_self (n+1))))))

/-- A neighbourhood of a finite set `F`, cut out by finitely many lower endpoints. -/
def patch {q : Index} (F : Finset Index) (p : Finset (Iio q)) : Set Index :=
  ⋃ i ∈ F, Iic i ∩ ⋂ a ∈ p, {j | a.val < i → a.val < j}

theorem open_patch {q : Index} (F : Finset Index) (p : Finset (Iio q)) :
    IsOpen (patch F p) := by
  unfold patch
  refine isOpen_iUnion fun i => isOpen_iUnion fun _ =>
    (open_initial i).inter (isOpen_biInter_finset fun a _ => ?_)
  by_cases h : a.val < i
  · simpa [h, Ioi] using (isOpen_Ioi (a := a.val))
  simp [h]

theorem mem_patch {q i : Index} {F : Finset Index} (p : Finset (Iio q)) (hi : i ∈ F) :
    i ∈ patch F p :=
  mem_iUnion₂.mpr ⟨i, hi, self_mem_Iic, mem_iInter₂.mpr fun _ _ h => h⟩

theorem exists_patch {q : Index} {F : Finset Index} (hq : ∀ i ∈ F, i ≤ q)
    {U : Set Index} (ho : IsOpen U) (hu : ∀ i ∈ F, i ∈ U) :
    ∃ p : Finset (Iio q), patch F p ⊆ U := by
  classical
  have hex (i : F) :
      ∃ p : Finset (Iio q), ∀ j ≤ i.val, (∀ a ∈ p, a.val < i.val → a.val < j) → j ∈ U := by
    by_cases h : ∃ l, l < i.val
    · obtain ⟨l, hl, hs⟩ := exists_Ioc_subset_of_mem_nhds
        (ho.mem_nhds (hu _ i.property)) h
      let a : Iio q := ⟨l, hl.trans_le (hq _ i.property)⟩
      exact ⟨{a}, fun j hj ha => hs ⟨ha a (Finset.mem_singleton_self _) hl, hj⟩⟩
    refine ⟨∅, fun j hj _ => ?_⟩
    rw [hj.eq_or_lt.resolve_right (fun hp => h ⟨j, hp⟩)]
    exact hu _ i.property
  choose p hp using hex
  refine ⟨F.attach.biUnion p, ?_⟩
  intro j hj
  obtain ⟨i, hi, hji, h⟩ := mem_iUnion₂.mp hj
  exact hp ⟨i, hi⟩ j hji fun a ha =>
    mem_iInter₂.mp h a (Finset.mem_biUnion.mpr ⟨⟨i, hi⟩, Finset.mem_attach _ _, ha⟩)

theorem parameter_bound (q : Index) :
    #(Finset (Iio q) × ℕ) < CardinalCharacteristics.boundingNumber := by
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
  apply Cardinal.mul_lt_of_lt aleph0_lt_boundingNumber.le _ aleph0_lt_boundingNumber
  rcases finite_or_infinite (Iio q) with h | h
  · exact Cardinal.mk_le_aleph0.trans_lt aleph0_lt_boundingNumber
  rw [Cardinal.mk_finset_of_infinite]
  exact cardinal_initial_boundingIndex q

local instance : T2Space (CpSpace X) :=
  inferInstanceAs (T2Space {f : X → ℝ // Continuous f})

variable {z : CpSpace X} {r t s : ℝ} {P : Set (CpSpace X)}

/-- A closed selection works on all finite subsets of some open neighbourhood of the
specified levels together with an entire tail. -/
theorem cover_near (hrt : r < t) (hts : t < s)
    (hP : ∀ G : Finset Index, ∃ f ∈ P, ∀ j ∈ G, err z f (level j) < r)
    (F : Finset Index) :
    ∃ (V : Set Index) (a : Index) (B : Set (CpSpace X)),
      IsOpen V ∧ (∀ i ∈ F, i ∈ V) ∧ B ⊆ P ∧ IsClosed B ∧
      ∀ b : Index, ∃ f ∈ B, ∀ j ≤ b, j ∈ V ∨ a < j → err z f (level j) < s := by
  classical
  have ho (f) : IsOpen {i | err z f (level i) < r} :=
    isOpen_lt ((err_continuous _ _).comp level_continuous) continuous_const
  by_cases he : ∃ f ∈ P, (∀ i ∈ F, err z f (level i) < r) ∧
      ∀ᶠ i in atTop, err z f (level i) < s
  · obtain ⟨f, hf, hF, ht⟩ := he
    obtain ⟨a, ha⟩ := eventually_atTop.mp ht
    refine ⟨_, a, {f}, ho f, hF, singleton_subset_iff.mpr hf, isClosed_singleton, ?_⟩
    refine fun b => ⟨f, rfl, fun j _ hj => ?_⟩
    exact hj.elim (fun h => lt_trans h (hrt.trans hts)) (fun h => ha _ h.le)
  obtain ⟨q, hq⟩ := F.exists_le
  let Q (p : Finset (Iio q)) := {f ∈ P | ∀ i ∈ patch F p, err z f (level i) < r}
  let H (d : Finset (Iio q) × ℕ) (a b : Index) :=
    ∃ f ∈ Q d.1, (∀ j, a < j → j ≤ b → err z f (level j) < r) ∧
      (∀ᶠ j in atTop, t ≤ err z f (level j)) ∧ ∀ n, d.2 ≤ n → t ≤ err z f (tip n)
  have hmono : ∀ d a b a' b', H d a b → a ≤ a' → b' ≤ b → H d a' b' := by
    rintro d a b a' b' ⟨f, hf, hlow, hh⟩ ha hb
    exact ⟨f, hf, fun j hj hj' => hlow _ (ha.trans_lt hj) (hj'.trans hb), hh⟩
  have hex (b : Index) (hb : ⊥ < b) : ∃ d a, a < b ∧ H d a b := by
    obtain ⟨f, hf, h⟩ := hP (insert b F)
    have hF (i) (hi : i ∈ F) := h i (Finset.mem_insert_of_mem hi)
    obtain ⟨p, hp⟩ := exists_patch hq (ho f) hF
    obtain ⟨a, ha, hlo⟩ := exists_Ioc_subset_of_mem_nhds
      ((ho f).mem_nhds (h b (Finset.mem_insert_self _ _))) ⟨⊥, hb⟩
    have hh := (tail_dichotomy ((err_continuous z f).comp level_continuous) hts).resolve_left
      (fun htail => he ⟨f, hf, hF, htail⟩)
    have ht := tips_in_closure (isOpen_lt continuous_const (err_continuous z f)) hh
    obtain ⟨m, hm⟩ := eventually_atTop.mp ht
    refine ⟨(p, m), a, ha, f, ⟨hf, fun _ hi => hp hi⟩, fun j h1 h2 => hlo ⟨h1, h2⟩,
      hh.mono fun _ hj => hj.le, fun n hn => ?_⟩
    exact closure_minimal (fun {_} hx => le_of_lt hx)
      (isClosed_le continuous_const (err_continuous z f)) (hm n hn)
  obtain ⟨⟨p, m⟩, a, h⟩ := uniform_intervals (parameter_bound q) H hmono hex
  obtain ⟨B, hB, hc, hcov⟩ := closed_selection (P := Q p) (z := z) (m := m) (a := a) hrt h
  refine ⟨patch F p, a, B, open_patch _ _, fun _ hi => mem_patch _ hi,
    fun _ hf => (hB hf).1, hc, ?_⟩
  intro b
  obtain ⟨f, hf, hl⟩ := hcov b
  refine ⟨f, hf, fun j hj h' => lt_trans ?_ (hrt.trans hts)⟩
  exact h'.elim ((hB hf).2 j) fun h1 => hl j h1 hj

/-- At a fixed precision a single closed selection covers all tuples of a fixed length. -/
theorem cover_tuples (hrt : r < t) (hts : t < s)
    (hP : ∀ G : Finset Index, ∃ f ∈ P, ∀ j ∈ G, err z f (level j) < r) (k : ℕ) :
    ∃ B ⊆ P, IsClosed B ∧
      ∀ x : Fin k → Index, ∃ f ∈ B, ∀ i, err z f (level (x i)) < s := by
  classical
  let proj : WithTop Index → Index := WithTop.untopD ⊥
  let F (x : Fin k → WithTop Index) := Finset.univ.image (proj ∘ x)
  choose V a B ho hv hb hc hcov using fun x => cover_near hrt hts hP (F x)
  let W (x : Fin k → WithTop Index) :=
    WithTop.some '' V x ∪ Ioi (a x : WithTop Index)
  have hw (x) : IsOpen (W x) :=
    (WithTop.isOpenEmbedding_coe.isOpenMap _ (ho x)).union isOpen_Ioi
  let U (x : Fin k → WithTop Index) := ⋂ i, (fun y : Fin k → WithTop Index => y i) ⁻¹' W x
  have hu (x) : IsOpen (U x) := isOpen_iInter_of_finite fun i =>
    (hw x).preimage (continuous_apply i)
  have hx (x : Fin k → WithTop Index) : x ∈ U x := by
    apply mem_iInter.mpr
    intro i
    have hmem : proj (x i) ∈ V x := hv x _ (Finset.mem_image_of_mem _ (Finset.mem_univ i))
    change x i ∈ W x
    generalize x i = y at hmem ⊢
    cases y with
    | top => exact Or.inr (WithTop.coe_lt_top _)
    | coe j => exact Or.inl ⟨j, hmem, rfl⟩
  obtain ⟨L, hL⟩ := isCompact_univ.elim_finite_subcover U hu
    (fun x _ => mem_iUnion.mpr ⟨x, hx x⟩)
  refine ⟨⋃ x ∈ L, B x, iUnion₂_subset fun x _ => hb x,
    isClosed_biUnion_finset (fun x _ => hc x), ?_⟩
  intro y
  obtain ⟨x, hxL, he⟩ := mem_iUnion₂.mp (hL (mem_univ (WithTop.some ∘ y)))
  obtain ⟨b, hb⟩ := (finite_range y).bddAbove
  obtain ⟨f, hf, h⟩ := hcov x b
  refine ⟨f, mem_iUnion₂.mpr ⟨x, hxL, hf⟩, fun i => h _ (hb (mem_range_self i)) ?_⟩
  have hmem : (y i : WithTop Index) ∈ W x := mem_iInter.mp he i
  rcases hmem with ⟨j, hj, heq⟩ | hlt
  · exact Or.inl (WithTop.coe_injective heq ▸ hj)
  exact Or.inr (WithTop.coe_lt_coe.mp hlt)

end TopologyByExample.OpenProblems.Solutions.TbeOp0639
