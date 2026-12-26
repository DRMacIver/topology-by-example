/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.StationTransfer
public import TopologyByExample.Forcing.Capture.Signs.Small.ArithmeticMove
public import TopologyByExample.Forcing.Capture.Signs.Small.Canonical
public import TopologyByExample.Forcing.Capture.Signs.Small.Images
public import TopologyByExample.Forcing.Boolean.Elementary.Relations
public import TopologyByExample.Forcing.ProperModels.Stem
public import TopologyByExample.Forcing.Capture.Signs.Stages.SectionTests
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.Scores

/-!
# Limits of values at the signs of names

A station handles the residues of the fields which are tabulated below its row. For all the
arrays and tables of an elementary submodel this gives a limit theorem without a chart: the
values of a field at the signs of a list of names converge along the ultrafilter of the
station to the value of a projection at the signs of the labels. When the tables themselves
converge and are uniformly tight, the limit is the value of the limiting table at the signs
of the labels of the names.

The representatives of the variables, the residues and the change of basis are arithmetic in
the sections of the tests of the submodel, and a section is read from a test of the submodel
at a parameter which records its constant.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Elementary Capture.Trace Topology Germ Walsh Language CaptureGuides
open Program
open Filter hiding seq

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N S X B U W Z T δ t v f g : ZFSet.{u}}

namespace Walsh

variable {α ι κ ν : Type*} {D : Filter α} {σ : α → Finset κ → Finset ι} {F : α → Series ι}
  {G : Series κ}

/-- Coefficients along moved positions converge after the series are moved. -/
theorem Projects.carried (h : Projects D σ F G) (τ : α → ι ↪ ν) :
    Projects D (fun a m ↦ (σ a m).map (τ a)) (fun a ↦ carry (τ a) (F a)) G := fun m ↦
  (h m).congr fun a ↦ (carry_map (τ a) (F a) _).symm

/-- Moved positions represent the significant coefficients of the moved series. -/
theorem Tight.carried (h : Tight D σ F) (τ : α → ι ↪ ν) :
    Tight D (fun a m ↦ (σ a m).map (τ a)) fun a ↦ carry (τ a) (F a) := by
  intro ε hε
  obtain ⟨K, hK⟩ := h ε hε
  refine ⟨K, hK.mono fun a ha m hm ↦ ?_⟩
  beta_reduce at hm
  by_cases hr : m ∈ Set.range (Finset.map (τ a))
  · obtain ⟨m, rfl⟩ := hr
    rw [carry_map] at hm
    obtain ⟨n, hn, rfl⟩ := ha m hm
    exact ⟨n, hn, rfl⟩
  rw [carry_zero _ _ hr, abs_zero] at hm
  exact absurd hε hm.not_gt

end Walsh

namespace Language

variable {m : Language.{u}} (hu : Ultra V U) (F : ZFSet.{u} → ℕ → ℕ → Series ℕ)

/-- A language whose space and tests belong to the model. -/
def Internal (V : Set ZFSet.{u}) (m : Language.{u}) : Prop := m.space ∈ V ∧ ∀ e ∈ m.tests, e ∈ V

/-- An ultrafilter of the model decides every arithmetic predicate of an internal language. -/
theorem Internal.decided {m : Language.{u}} (hV : m.Internal V) {α : Type*} [Codec m α]
    {P : ZFSet.{u} → ℕ → α → Prop} (h : m.Arith fun t _ (p : ℕ × α) ↦ P t p.1 p.2)
    (hu : Ultra V U) (ht : t ∈ m.space) (a : α) :
    (∀ᶠ n in roll hu, P t n a) ∨ ∀ᶠ n in roll hu, ¬ P t n a := by
  obtain ⟨Q, hq, he⟩ := Arith.bundle (P := P) h
  let x := ZFSet.pair t (m.write a)
  let e := ZFSet.sep (fun z ↦ Q (unpack z).1 (unpack z).2) m.space
  have hx : x ∈ m.space := m.alg.pair ht (m.arg a)
  have he' : e ∈ V := hV.2 _ hq.test
  have hx' := trans hV.1 hx
  have ha : ZFSet.sep (row e x) ZFSet.omega ∈ V :=
    sep_mem_of_definable (by unfold row; zfdef) omega_mem
  have hh (n : ℕ) : P t n a ↔ zfNat n ∈ ZFSet.sep (row e x) ZFSet.omega := by
    rw [ZFSet.mem_sep, and_iff_right (zfNat_mem_omega _)]
    exact ((row_code (Γ := Q) m.alg.toDomain hx (m.alg.nat (zfNat_mem_omega n))).trans
      (he t ht a n)).symm
  exact (decides hu ha ZFSet.sep_subset).imp (roll_iff hu hh).mpr
    (roll_iff hu (fun n ↦ not_congr (hh n))).mpr

/-- No earlier selected position agrees with this one along the ultrafilter. -/
def Leading (t : ZFSet.{u}) (i : ℕ) : Prop :=
  ∀ k < i, ¬ ∀ᶠ l in roll hu, select F t l k = select F t l i

/-- The selected positions with the repetitions left out. -/
def represent (t : ZFSet.{u}) (l j : ℕ) : ℕ := select F t l (Nat.nth (Leading hu F t) j)

variable {hu F}

/-- Every selected position agrees with one that is not a repetition. -/
theorem exists_leading (t : ZFSet.{u}) (i : ℕ) :
    ∃ k, Leading hu F t k ∧ ∀ᶠ l in roll hu, select F t l k = select F t l i := by
  classical
  have h : ∃ k, ∀ᶠ l in roll hu, select F t l k = select F t l i := ⟨i, .of_forall fun _ ↦ rfl⟩
  refine ⟨Nat.find h, fun k hk he ↦ Nat.find_min h hk ?_, Nat.find_spec h⟩
  exact (he.and (Nat.find_spec h)).mono fun _ h ↦ h.1.trans h.2

/-- Infinitely many of the selected positions are not repetitions. -/
theorem leading_infinite (t : ZFSet.{u}) : {i | Leading hu F t i}.Infinite := by
  choose k hk he using fun i ↦ exists_leading (hu := hu) (F := F) t (Nat.pair 0 i)
  refine Set.infinite_of_injective_forall_mem (f := k) (fun i j h ↦ ?_) hk
  obtain ⟨l, h₁, h₂⟩ := ((he i).and (he j)).exists
  rw [h] at h₁
  simpa [select] using h₁.symm.trans h₂

/-- The list without repetitions represents every selected position. -/
theorem represent_covers (t : ZFSet.{u}) : Covers (roll hu) (represent hu F t) (select F t) := by
  intro i
  obtain ⟨k, hk, he⟩ := exists_leading (hu := hu) (F := F) t i
  obtain ⟨j, hj⟩ := (Nat.range_nth_of_infinite (leading_infinite t)).ge hk
  exact ⟨j, he.mono fun l h ↦ by rw [represent, hj, h]⟩

variable [Numerical m]

/-- The list without repetitions is arithmetic. -/
theorem represent_code (hF : m.Expansion fun t _ (s : ℕ × ℕ) ↦ F t s.1 s.2)
    (hm : Measurable m.space m.tests U) :
    m.Fn fun t _ (s : ℕ × ℕ) ↦ represent hu F t s.1 s.2 := by
  have hs := selections (F := F) hF
  have h₁ : m.Arith fun t _ (p : ℕ × ℕ) ↦
      ∀ᶠ l in roll hu, select F t l p.2 = select F t l p.1 := by
    refine Arith.eventual (P := fun t l (p : ℕ × ℕ) ↦ select F t l p.2 = select F t l p.1) ?_ hu hm
    exact Arith.eq (hs.comp (Simple.id.fst.pair Simple.id.snd.snd).fn)
      (hs.comp (Simple.id.fst.pair Simple.id.snd.fst).fn)
  have h₂ : m.Arith fun t _ (p : ℕ × ℕ) ↦ Leading hu F t p.2 := by
    apply Arith.all
    apply Arith.imp (Arith.lt Simple.id.snd.fn Simple.id.fst.snd.fn)
    exact Arith.not (h₁.pull (Simple.id.fst.snd.pair Simple.id.snd))
  have h₃ := Fn.nth (P := fun t _ (_ : ℕ) i ↦ Leading hu F t i) h₂
  exact hs.comp (Simple.id.fst.fn.pair h₃)

/-- Different positions in the list without repetitions are eventually distinct. -/
theorem represent_distinct (hF : m.Expansion fun t _ (s : ℕ × ℕ) ↦ F t s.1 s.2)
    (hV : m.Internal V) (ht : t ∈ m.space) : Distinct (roll hu) (represent hu F t) := by
  have hd (a b : ℕ) := hV.decided
    (P := fun t l (p : ℕ × ℕ) ↦ select F t l p.1 = select F t l p.2)
    (Arith.eq ((selections (F := F) hF).comp (Simple.id.fst.pair Simple.id.snd.fst).fn)
      ((selections (F := F) hF).comp (Simple.id.fst.pair Simple.id.snd.snd).fn)) hu ht (a, b)
  have hl := leading_infinite (hu := hu) (F := F) t
  have key {i j} (h : i < j) : ∀ᶠ l in roll hu, represent hu F t l i ≠ represent hu F t l j :=
    (hd _ _).resolve_left (Nat.nth_mem_of_infinite hl j _ (Nat.nth_strictMono hl h))
  intro i j hne
  rcases hne.lt_or_gt with h | h
  · exact key h
  exact (key h).mono fun _ h ↦ h.symm

omit [Numerical m] in
/-- The image of a monomial under a substitution depending on the index is arithmetic. -/
theorem Fn.fmap_at {ι κ α : Type*} [Codec m α] [Codec m ι] [Codec m κ]
    {p : ZFSet.{u} → α → ι ↪ κ} (hp : m.Fn fun t _ (a : α × ι) ↦ p t a.1 a.2) :
    m.Fn fun t _ (a : α × Finset ι) ↦ a.2.map (p t a.1) := by
  have hh : m.Arith fun t _ (v : (α × Finset ι) × Finset κ) ↦
      ∀ j, j ∈ v.2 ↔ ∃ i ∈ v.1.2, p t v.1.1 i = j := by
    apply Arith.all
    apply Arith.iff (Arith.mem Simple.id.snd.fn Simple.id.fst.snd.fn)
    apply Arith.ex
    exact (Arith.mem Simple.id.snd.fn Simple.id.fst.fst.fst.snd.fn).and
      (Arith.eq (hp.pull (Simple.id.fst.fst.fst.fst.pair Simple.id.snd)) Simple.id.fst.snd.fn)
  refine hh.of_iff fun t _ _ _ v ↦ ?_
  exact ⟨fun h ↦ Finset.ext fun i ↦ Finset.mem_map.trans (h i).symm, fun he i ↦ by
    rw [← he, Finset.mem_map]⟩

/-- Moving the variables of a field by a substitution depending on the index is arithmetic. -/
theorem Expansion.carry_at {ι κ α : Type*} [Codec m α] [Codec m ι] [Codec m κ]
    {F : ZFSet.{u} → α → Series ι} {p : ZFSet.{u} → α → ι ↪ κ}
    (hf : m.Expansion fun t _ ↦ F t) (hp : m.Fn fun t _ (a : α × ι) ↦ p t a.1 a.2) :
    m.Expansion fun t _ i ↦ Walsh.carry (p t i) (F t i) := by
  have hm := Fn.fmap_at hp
  have ha : m.Arith fun t _ (v : (α × Finset κ) × Fraction) ↦
      ∃ s, s.map (p t v.1.1) = v.1.2 ∧ fraction v.2 < F t v.1.1 s := by
    apply Arith.ex
    apply Arith.and (Arith.eq (hm.pull (Simple.id.fst.fst.fst.pair Simple.id.snd))
      Simple.id.fst.fst.snd.fn)
    exact (Scalar.comp₂ hf Simple.id.fst.fst.fst.fn Simple.id.snd.fn).cut Simple.id.fst.snd.fn
  have hb : m.Arith fun t _ (v : (α × Finset κ) × Fraction) ↦
      ¬ ∃ s : Finset ι, s.map (p t v.1.1) = v.1.2 := by
    apply Arith.not
    apply Arith.ex
    exact Arith.eq (hm.pull (Simple.id.fst.fst.fst.pair Simple.id.snd)) Simple.id.fst.fst.snd.fn
  refine (ha.or (hb.and (Scalar.zero.cut Simple.id.snd.fn))).of_iff fun t _ _ _ v ↦ ?_
  beta_reduce
  constructor
  · rintro (⟨s, he, hs⟩ | ⟨he, h⟩)
    · rw [← he, carry_map]
      exact hs
    rw [carry_zero _ _ he]
    exact h
  intro h
  by_cases he : v.1.2 ∈ Set.range (Finset.map (p t v.1.1))
  · obtain ⟨s, hs⟩ := he
    rw [← hs, carry_map] at h
    exact .inl ⟨s, hs, h⟩
  rw [carry_zero _ _ he] at h
  exact .inr ⟨he, h⟩

omit [Numerical m] in
/-- Totalizing a family of substitutions to embeddings is arithmetic. -/
theorem Fn.embed_at {α : Type*} [Codec m α] {g : ZFSet.{u} → α → ℕ → ℕ}
    (h : m.Fn fun t _ (a : α × ℕ) ↦ g t a.1 a.2) :
    m.Fn fun t _ (a : α × ℕ) ↦ embed (g t a.1) a.2 := by
  classical
  have hp : m.Arith fun t _ (a : α × ℕ) ↦ Function.Injective (g t a.1) := by
    have ha : m.Arith fun t _ (a : α × ℕ) ↦ ∀ i j, g t a.1 i = g t a.1 j → i = j := by
      apply Arith.all
      apply Arith.all
      apply Arith.imp
      · exact Arith.eq (h.pull (Simple.id.fst.fst.fst.pair Simple.id.fst.snd))
          (h.pull (Simple.id.fst.fst.fst.pair Simple.id.snd))
      exact Arith.eq Simple.id.fst.snd.fn Simple.id.snd.fn
    exact ha.of_iff fun _ _ _ _ _ ↦ ⟨fun h _ _ ↦ h _ _, fun h _ _ e ↦ h e⟩
  refine Arith.of_iff (Fn.ite hp h Simple.id.snd.fn) ?_
  intro t _ f _ a
  by_cases he : Function.Injective (g t a.1.1) <;> simp [embed, he]

omit [Numerical m] in
/-- The coefficients of a field along an arithmetic substitution converge to its projection. -/
theorem Internal.projection (hV : m.Internal V) {v : ZFSet.{u} → ℕ → ℕ → ℕ}
    (hF : m.Expansion fun t _ (s : ℕ × ℕ) ↦ F t s.1 s.2)
    (hv : m.Fn fun t _ (s : ℕ × ℕ) ↦ v t s.1 s.2) (ht : t ∈ m.space) {n d : ℕ} {C : ℝ}
    (hb : ∀ᶠ i in roll hu, Weight (F t i n) d C) :
    Projects (roll hu) (imageVar (v t)) (fun i ↦ F t i n) (projected hu F v t n) :=
  project_spec hb fun s q ↦ hV.decided (P := fun t i (p : (ℕ × Finset ℕ) × Fraction) ↦
    fraction p.2 < F t i p.1.1 (imageVar (v t) i p.1.2)) (comparisons (F := F) (v := v) hF hv)
      hu ht ((n, s), q)

omit [Numerical m] in
/-- Lookup in a basis is arithmetic when the comparisons with the basis are. -/
theorem slot_table (hv : Basis m.space m.tests W v) {α : Type*} [Codec m α]
    {g : ZFSet.{u} → α → ZFSet.{u}}
    (h : m.Arith fun w _ (p : α × ℕ) ↦ seq v w p.2 = g w p.1) :
    m.Fn fun w _ a ↦ slot v w (g w a) := by
  have he : m.Arith fun w _ (p : α × ℕ) ↦ ∃ j, seq v w j = g w p.1 := by
    apply Arith.ex
    exact h.pull (g := fun p : (α × ℕ) × ℕ ↦ (p.1.1, p.2)) (Simple.id.fst.fst.pair Simple.id.snd)
  refine (h.or (he.not.and (Arith.eq Simple.id.snd.fn (Fn.const 0)))).of_iff fun _ ht _ _ _ ↦ ?_
  exact (slot_eq hv ht _).symm

/-- A row of an exam with an index in its parameter is an arithmetic field. -/
theorem read_row {e : ZFSet.{u}} (he : e ∈ m.tests) (r : ℕ) :
    m.Expansion fun t _ (s : ℕ × ℕ) ↦ matrix (exam e (joinArg t s.1)) r s.2 := by
  let R t p := row e (ZFSet.pair t (unpack (unpack p).1).1)
    (ZFSet.pair (unpack (unpack p).1).2 (unpack p).2)
  have a := m.alg
  have hr : Binary m.space m.tests R := by unfold R row; trace_def a
  have h : m.Scalar fun t _ (p : ℕ × ℕ × ℕ × Finset ℕ) ↦ exam e (joinArg t p.1) p.2 := by
    unfold exam
    apply Scalar.amount
    refine Arith.start hr fun t ht i ↦ ?_
    rcases i with ⟨⟨i, s⟩, q⟩
    simp only [R, write_pair, unpack_pair]
    rfl
  exact Scalar.comp (g := fun t _ (p : ℕ × ℕ × ℕ × Finset ℕ) ↦ exam e (joinArg t p.1) p.2)
    (φ := fun _ _ (q : (ℕ × ℕ) × Finset ℕ) ↦ (q.1.1, r, q.1.2, q.2)) h
    (Simple.id.fst.fst.fn.pair ((Fn.const r).pair (Simple.id.fst.snd.fn.pair Simple.id.snd.fn)))

end Language

section Transport

/-- A constant, a parameter, an index and a value, as they occur in the code of a section. -/
private theorem pure_entry (c x i y r : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ρ c) (ZFSet.pair (ZFSet.pair (ρ x) (ρ i)) (ρ y)) ∈ ρ r :=
  (Shape.node (.var c) (.node (.node (.var x) (.var i)) (.var y))).mem r

/-- Three nested pairs, as they occur in the code of an array with a double index. -/
private theorem pure_twice (c x i y r : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ZFSet.pair (ZFSet.pair (ρ c) (ρ x)) (ρ i)) (ρ y) ∈ ρ r :=
  (Shape.node (.node (.node (.var c) (.var x)) (.var i)) (.var y)).mem r

variable (hk : ElemModel V θ N) (hS : S ∈ N) (hB : B ∈ N) (a : Algebra S B)

include hk hS hB a

/-- A table in the sections is read from a table of the submodel at a parameter
recording one constant. -/
theorem exists_table (hg : g ∈ sections N S B) :
    ∃ e ∈ N, e ∈ B ∧ ∃ c ∈ S, ∀ t ∈ S, ∀ i ∈ S, ∀ y ∈ S,
      row e (ZFSet.pair (ZFSet.pair c t) i) y ↔
        row g (ZFSet.pair (ZFSet.pair c t) i) y := by
  obtain ⟨-, E, hE, hEB, c, hc, h⟩ := ZFSet.mem_sep.mp hg
  have : ∃ e ∈ N, e ∈ B ∧ ∀ w ∈ S, w ∈ e ↔ ∃ c ∈ S, ∃ t ∈ S, ∃ i ∈ S, ∃ y ∈ S, ∃ r ∈ S,
      ∃ s ∈ S, r = ZFSet.pair c t ∧ s = ZFSet.pair r i ∧ w = ZFSet.pair s y ∧
        ZFSet.pair c (ZFSet.pair s y) ∈ E := by
    elem_witness [pure_right]
    exact test_witness hk hB (by trace_def a)
  obtain ⟨e, he, heB, h'⟩ := this
  refine ⟨e, he, heB, c, hc, fun t ht i hi y hy ↦ ?_⟩
  have hr := a.pair hc ht
  have hs := a.pair hr hi
  have hw := a.pair hs hy
  unfold row
  rw [h' _ hw, h _ hw]
  refine ⟨?_, fun hh ↦ ⟨c, hc, t, ht, i, hi, y, hy, _, hr, _, hs, rfl, rfl, rfl, hh⟩⟩
  rintro ⟨_, -, _, -, _, -, _, -, _, -, _, -, rfl, rfl, hp, hh⟩
  obtain ⟨h₁, rfl⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨h₂, rfl⟩ := ZFSet.pair_inj.mp h₁
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
  exact hh

/-- An array in the sections is read from an array of the submodel. -/
theorem exists_array (hω : ZFSet.omega ∈ B) (hf : Array S (sections N S B) f) :
    ∃ g ∈ N, Array S B g ∧ ∃ c ∈ S, ∀ x ∈ S, ∀ i, seq g (ZFSet.pair c x) i = seq f x i := by
  obtain ⟨-, E, hE, hEB, c, hc, h⟩ := ZFSet.mem_sep.mp hf.mem
  have hωN := hk.omega_in
  have hD := hk.prod_mem hS hωN
  let R r i y := ∃ c ∈ S, ∃ x ∈ S, r = ZFSet.pair c x ∧
    ZFSet.pair c (ZFSet.pair (ZFSet.pair x i) y) ∈ E
  let P r i := ∃ y ∈ S, R r i y ∧ ∀ y' ∈ S, R r i y' → y' = y
  have hR : Ternary S B R := by unfold R; trace_def a
  have hP : Binary S B P := by unfold P; trace_def a [hR]
  have hl : Listing S B fun r i y ↦ (R r i y ∧ P r i) ∨ (¬ P r i ∧ y = ∅) := by
    refine ⟨by trace_def a [hR, hP], fun r _ i _ ↦ ?_⟩
    by_cases hp : P r i
    · obtain ⟨y, hy, hh, hu⟩ := id hp
      exact ⟨y, ⟨hy, .inl ⟨hh, hp⟩⟩, fun y' ⟨hy', h⟩ ↦
        hu y' hy' (h.resolve_right fun h ↦ h.1 hp).1⟩
    exact ⟨∅, ⟨a.empty, .inr ⟨hp, rfl⟩⟩, fun y' ⟨_, h⟩ ↦ (h.resolve_left fun h ↦ hp h.2).2⟩
  obtain ⟨g, hg, hh⟩ := array_of_listing a hω hl
  have key : ∃ g ∈ N, g ∈ B ∧ ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) S g ∧
      ∀ r ∈ S, ∀ i ∈ ZFSet.omega, ∀ y ∈ S, R r i y → (∀ y' ∈ S, R r i y' → y' = y) →
        ZFSet.pair (ZFSet.pair r i) y ∈ g := by
    have hw : ∃ g ∈ B, ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) S g ∧
        ∀ r ∈ S, ∀ i ∈ ZFSet.omega, ∀ y ∈ S, R r i y → (∀ y' ∈ S, R r i y' → y' = y) →
          ZFSet.pair (ZFSet.pair r i) y ∈ g := by
      refine ⟨g, hg.mem, hg.func, fun r hr i hi y hy h hu ↦ (hg.at_iff hr hi).mpr ?_⟩
      have := (hh r hr i hi).resolve_right fun h' ↦ h'.1 ⟨y, hy, h, hu⟩
      exact hu _ (hg.name hr hi) this.1
    unfold R at *
    generalize ZFSet.prod S ZFSet.omega = D at *
    elem_witness [pure_left, pure_entry]
    exact hw.imp fun g ⟨h, h'⟩ ↦ ⟨hk.down (hk.member hB) h, h, h'⟩
  obtain ⟨g, hgN, hgB, hgf, hh⟩ := key
  have hg : Array S B g := ⟨hgB, hgf⟩
  refine ⟨g, hgN, hg, c, hc, fun x hx i ↦ ?_⟩
  have hi := zfNat_mem_omega.{u} i
  have hr := a.pair hc hx
  have hy := hf.seq_mem hx i
  have he {y} (hy : y ∈ S) : R (ZFSet.pair c x) (zfNat i) y ↔ seq f x i = y := by
    rw [seq, ← hf.at_iff hx hi, row, h _ (a.pair (a.pair hx (a.nat hi)) hy)]
    refine ⟨?_, fun hh ↦ ⟨c, hc, x, hx, rfl, hh⟩⟩
    rintro ⟨_, -, _, -, hp, hh⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact hh
  exact (hg.at_iff hr hi).mp (hh _ hr _ hi _ hy ((he hy).mpr rfl) fun y' hy' h ↦
    ((he hy').mp h).symm)

end Transport

/-- A station which handles the signs `Z` for all the tests of an elementary submodel, on
every pool of the submodel contained in `T`. -/
structure Station.Within (p : Station V S X B) (θ N δ T Z : ZFSet.{u}) : Prop where
  /-- The submodel is elementary. -/
  model : ElemModel V θ N
  /-- The space belongs to the submodel. -/
  space : S ∈ N
  /-- The test algebra belongs to the submodel. -/
  algebra : B ∈ N
  /-- The table of primitive recursive functions belongs to the submodel. -/
  primitives : PartitionTight.primSet ∈ N
  /-- The ultrafilter at the level of the station belongs to the submodel. -/
  ultrafilter : apply p.D p.level ∈ N
  /-- Arrays of the submodel are ranked below the row. -/
  available : ∀ f ∈ N, Array S B f → p.Available δ f
  /-- Tests of the submodel are ranked below the row. -/
  known : ∀ e ∈ N, e ∈ B → p.Known δ e
  /-- The row handles the signs on the pools of the submodel. -/
  good : ∀ W ∈ N, W ∈ B → ZFSet.omega ⊆ W → W ⊆ T → p.Good δ W Z

namespace Station.Within

variable {p : Station V S X B} (h : p.Within θ N δ T Z)

/-- The numerical language of the sections of the submodel. -/
abbrev lang : Language.{u} := sectionLanguage h.model h.space h.algebra p.frame

include h

/-- The space and the sections belong to the model. -/
theorem internal : h.lang.Internal V :=
  ⟨p.stored.domain, fun _ he ↦ trans p.stored.tests (sections_sub he)⟩

/-- The sections carry the primitive recursive functions. -/
theorem numerical : h.lang.Numerical :=
  section_numerical h.model h.space h.algebra p.frame p.stored h.primitives

/-- Limits along the ultrafilter of the station are measurable for the sections. -/
theorem measurable : Measurable S (sections N S B) (apply p.D p.level) :=
  section_measurable h.model h.space h.algebra p.frame.alg h.ultrafilter
    (fun _ hq _ hz ↦ p.frame.alg.nat (p.ultra.nat hq hz)) p.measurable

/-- The submodel contains a basis listing the values of an array of the submodel. -/
theorem exists_basis (hf : f ∈ N) (hfa : Array S B f) (hω : ZFSet.omega ⊆ T)
    (hT : ∀ x ∈ S, ∀ i, seq f x i ∈ T) :
    ∃ W v, v ∈ N ∧ Basis S B W v ∧ p.Good δ W Z ∧
      (∀ z ∈ W, z ∈ ZFSet.omega ∨ ∃ x ∈ S, ∃ i, seq f x i = z) ∧
      ∀ c ∈ S, ∀ t ∈ S, ∀ j i, seq f (joinArg t j) i ∈ Set.range (seq v (ZFSet.pair c t)) := by
  have hk := h.model
  have hS := h.space
  have hB := h.algebra
  have a := p.frame.alg
  have hωB := p.frame.naturals
  have hωN := hk.omega_in
  have hfB := hfa.mem
  have hD := hk.prod_mem hS hωN
  have : ∃ W ∈ N, W ∈ B ∧ ∀ z ∈ S, z ∈ W ↔ z ∈ ZFSet.omega ∨ ∃ x ∈ S, ∃ i ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair x i) z ∈ f := by
    elem_witness [pure_left]
    exact test_witness hk hB (by trace_def a)
  obtain ⟨W, hWN, hWB, hW⟩ := this
  have hW' z (hz : z ∈ W) : z ∈ ZFSet.omega ∨ ∃ x ∈ S, ∃ i, seq f x i = z := by
    refine ((hW z (a.sub hWB hz)).mp hz).imp id fun ⟨x, hx, i, hi, hh⟩ ↦ ?_
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    exact ⟨x, hx, i, (hfa.at_iff hx hi).mp hh⟩
  have hωW : ZFSet.omega ⊆ W := fun z hz ↦ (hW z (a.nat hz)).mpr (.inl hz)
  have hfW {x} (hx : x ∈ S) i : seq f x i ∈ W := (hW _ (hfa.seq_mem hx i)).mpr
    (.inr ⟨x, hx, _, zfNat_mem_omega i, (hfa.at_iff hx (zfNat_mem_omega i)).mpr rfl⟩)
  have hWT : W ⊆ T := fun z hz ↦ (hW' z hz).elim (fun h ↦ hω h) fun ⟨x, hx, i, he⟩ ↦
    he ▸ hT x hx i
  have hw : ∃ v ∈ B, ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) S v ∧
      (∀ t ∈ S, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ∀ y ∈ S,
        ZFSet.pair (ZFSet.pair t i) y ∈ v → ZFSet.pair (ZFSet.pair t j) y ∈ v → i = j) ∧
      (∀ t ∈ S, ∀ i ∈ ZFSet.omega, ∀ y ∈ S, ZFSet.pair (ZFSet.pair t i) y ∈ v → y ∈ W) ∧
      ∀ c ∈ S, ∀ t ∈ S, ∀ j ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, ∀ y ∈ S,
        ZFSet.pair (ZFSet.pair (ZFSet.pair t j) i) y ∈ f →
          ∃ l ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair (ZFSet.pair c t) l) y ∈ v := by
    obtain ⟨v, hv, hh⟩ := common_basis p.frame p.stored hWB hωW (Set.finite_singleton f)
      fun g hg ↦ hg ▸ hfa
    refine ⟨v, hv.mem, hv.func, ?_, ?_, ?_⟩
    · intro t ht i hi j hj y _ h₁ h₂
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact congrArg zfNat (hv.inj ht
        (((hv.at_iff ht hi).mp h₁).trans ((hv.at_iff ht hj).mp h₂).symm))
    · intro t ht i hi y _ h'
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      exact (hv.at_iff ht hi).mp h' ▸ hv.pool ht i
    intro c hc t ht j hj i hi y _ h'
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    have hr := a.pair hc ht
    have hx := a.pair ht (a.nat hj)
    obtain ⟨l, hl⟩ := hh _ hr f rfl _ hx (by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      rw [p.frame.pair hc ht, p.frame.pair ht (a.nat hj), p.frame.supp_nat]
      simp) i (hfW hx i)
    exact ⟨_, zfNat_mem_omega l, (hv.at_iff hr (zfNat_mem_omega l)).mpr
      (hl.trans ((hfa.at_iff hx hi).mp h'))⟩
  have hex : ∃ v ∈ N, v ∈ B ∧ ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) S v ∧
      (∀ t ∈ S, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ∀ y ∈ S,
        ZFSet.pair (ZFSet.pair t i) y ∈ v → ZFSet.pair (ZFSet.pair t j) y ∈ v → i = j) ∧
      (∀ t ∈ S, ∀ i ∈ ZFSet.omega, ∀ y ∈ S, ZFSet.pair (ZFSet.pair t i) y ∈ v → y ∈ W) ∧
      ∀ c ∈ S, ∀ t ∈ S, ∀ j ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, ∀ y ∈ S,
        ZFSet.pair (ZFSet.pair (ZFSet.pair t j) i) y ∈ f →
          ∃ l ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair (ZFSet.pair c t) l) y ∈ v := by
    generalize ZFSet.prod S ZFSet.omega = D at *
    elem_witness [pure_left, pure_twice]
    exact hw.imp fun v ⟨h, h'⟩ ↦ ⟨hk.down (hk.member hB) h, h, h'⟩
  obtain ⟨v, hvN, hvB, hfun, hinj, hpool, hlist⟩ := hex
  have hv : Array S B v := ⟨hvB, hfun⟩
  have hat t (ht : t ∈ S) (i : ℕ) : ZFSet.pair (ZFSet.pair t (zfNat i)) (seq v t i) ∈ v :=
    (hv.at_iff ht (zfNat_mem_omega i)).mpr rfl
  refine ⟨W, v, hvN, ⟨hv, fun t ht i j he ↦ PartitionForcing.zfNat_injective ?_,
    fun t ht i ↦ hpool t ht _ (zfNat_mem_omega i) _ (hv.seq_mem ht i) (hat t ht i)⟩,
    h.good W hWN hWB hωW hWT, hW', fun c hc t ht j i ↦ ?_⟩
  · exact hinj t ht _ (zfNat_mem_omega i) _ (zfNat_mem_omega j) _
      (hv.seq_mem ht i) (hat t ht i) (he ▸ hat t ht j)
  have hx := a.pair ht (a.nat (zfNat_mem_omega.{u} j))
  obtain ⟨l, hl, he⟩ := hlist c hc t ht _ (zfNat_mem_omega j) _ (zfNat_mem_omega i) _
    (hfa.seq_mem hx i) ((hfa.at_iff hx (zfNat_mem_omega i)).mpr rfl)
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  exact ⟨l, (hv.at_iff (a.pair hc ht) hl).mp he⟩

/-- The values of a field at the signs of an array of names converge to the value of a
projection at the signs of the labels. -/
theorem exists_limit (hf : f ∈ N) (hfa : Array S B f) (hω : ZFSet.omega ⊆ T)
    (hT : ∀ x ∈ S, ∀ i, seq f x i ∈ T) (hc : ∀ x ∈ S, ∀ i, ¬ HasTag p.k (seq f x i))
    {E : ZFSet.{u} → ℕ → ℕ → Series ℕ}
    (hE : h.lang.Expansion fun t _ (s : ℕ × ℕ) ↦ E t s.1 s.2) (ht : t ∈ S)
    (hinj : ∀ᶠ i in p.filter, Function.Injective fun j ↦ seq f (joinArg t j) i)
    {n d : ℕ} {C : ℝ} (hw : ∃ᶠ i in p.filter, Weight (E t i n) d C) :
    ∃ (w : ℕ ↪ ZFSet.{u}) (τ : ℕ → ℕ ↪ ℕ) (π : ℕ → ℕ → ℕ) (u : ℕ ↪ ZFSet.{u}) (G : Series ℕ),
      (∀ᶠ i in p.filter, ∀ j, w (τ i j) = seq f (joinArg t j) i) ∧
      (∀ a, w a ∈ T ∧ ¬ HasTag p.k (w a)) ∧
      (∀ j, u j ∈ S ∧ ∃ g x, Array S B g ∧ x ∈ S ∧ p.Label g x (u j) ∧
        ∀ i, seq g x i = w (π i j)) ∧
      Projects p.filter (imageVar π) (fun i ↦ carry (τ i) (E t i n)) G ∧
      Tight p.filter (imageVar π) (fun i ↦ carry (τ i) (E t i n)) ∧
      Tendsto (fun i ↦ value (E t i n) (assignment Z ∘ fun j ↦ seq f (joinArg t j) i)) p.filter
        (𝓝 (value G (assignment Z ∘ u))) := by
  have a := p.frame.alg
  let := h.numerical
  have hm := h.measurable
  have hV := h.internal
  obtain ⟨W, v, hv, hb, hg, hW, hl⟩ := h.exists_basis hf hfa hω hT
  have hvs : Basis S (sections N S B) W v :=
    ⟨⟨section_of_mem h.model h.space h.algebra a hv hb.mem, hb.func⟩, hb.inj, hb.pool⟩
  let τ r i := embed fun j ↦ slot v r (seq f (joinArg (unpack r).2 j) i)
  let Φ r i n := carry (τ r i) (E (unpack r).2 i n)
  have hτ : h.lang.Fn fun r _ (q : ℕ × ℕ) ↦ τ r q.1 q.2 := by
    refine Fn.embed_at (m := h.lang)
      (g := fun r i j ↦ slot v r (seq f (joinArg (unpack r).2 j) i)) ?_
    have hfs : Array S (sections N S B) f :=
      ⟨section_of_mem h.model h.space h.algebra a hf hfa.mem, hfa.func⟩
    have a' := sections_algebra h.model h.space h.algebra a
    let R w q := ∃ y ∈ S, row v (ZFSet.pair w (unpack q).2) y ∧
      row f (ZFSet.pair (ZFSet.pair (unpack w).2 (unpack (unpack q).1).2) (unpack (unpack q).1).1) y
    have hR : Binary S (sections N S B) R := by
      have h₁ := binary_row a' hvs.mem
      have h₂ := binary_row a' hfs.mem
      unfold R
      trace_def a' [h₁, h₂]
    refine slot_table (m := h.lang) hvs (g := fun r (q : ℕ × ℕ) ↦
      seq f (joinArg (unpack r).2 q.2) q.1) (Arith.start hR ?_)
    rintro w hw ⟨⟨i, j⟩, l⟩
    have ht := (a.projections hw).2
    have hx := arg_mem a ht j
    simp only [R, write_pair, write_nat, unpack_pair, hvs.at_iff hw (zfNat_mem_omega l)]
    have hh y := hfs.at_iff (z := y) hx (zfNat_mem_omega i)
    exact ⟨fun ⟨y, _, h, h'⟩ ↦ h.trans ((hh y).mp h').symm,
      fun h ↦ ⟨_, hfs.seq_mem hx i, h, (hh _).mpr rfl⟩⟩
  have hΦ : h.lang.Expansion fun r _ (s : ℕ × ℕ) ↦ Φ r s.1 s.2 := by
    refine Expansion.carry_at (m := h.lang) (F := fun r (s : ℕ × ℕ) ↦ E (unpack r).2 s.1 s.2)
      (p := fun r s ↦ τ r s.1) ?_ (hτ.pull (Simple.id.fst.fst.pair Simple.id.snd))
    exact Arith.param (m := h.lang)
      (P := fun t (q : ((ℕ × ℕ) × Finset ℕ) × Fraction) ↦ fraction q.2 < E t q.1.1.1 q.1.1.2 q.1.2)
      hE (g := fun r ↦ (unpack r).2) (.right (.var 0))
  have hπ := represent_code (hu := p.ultra) (F := Φ) hΦ hm
  obtain ⟨e, he, hres⟩ := residual_code (F := Φ) (v := represent p.ultra Φ) hΦ hπ p.ultra hm n
  obtain ⟨f₂, hf₂, hpos⟩ := positions (m := h.lang) h.lang.naturals hvs.toArray hπ
  obtain ⟨e₁, heN, heB, c, hcS, he₁⟩ := exists_table h.model h.space h.algebra a he
  obtain ⟨g, hgN, hga, c₂, hc₂, hg₂⟩ := exists_array h.model h.space h.algebra a
    p.frame.naturals hf₂
  obtain ⟨r, hr, hrt, hl, he₁⟩ : ∃ r ∈ S, (unpack r).2 = t ∧
      (∀ j i, seq f (joinArg t j) i ∈ Set.range (seq v r)) ∧
      ∀ i, series e₁ (joinArg r i) = residual p.ultra Φ (represent p.ultra Φ) r i n := by
    refine ⟨_, a.pair hcS ht, by simp, hl c hcS t ht, fun i ↦ ?_⟩
    rw [← hres _ (a.pair hcS ht) i]
    funext s
    unfold series
    congr 1
    funext q
    have hn (k : ℕ) := a.nat (zfNat_mem_omega.{u} k)
    exact propext (he₁ t ht _ (hn i) (argument s q) (a.pair
      (pack_mem a.toDomain fun k _ ↦ hn k) (a.pair (hn _) (a.pair (hn _) (hn _)))))
  let π := represent p.ultra Φ r
  have hd : Distinct p.filter π := represent_distinct hΦ hV hr
  obtain ⟨C', hC⟩ := exists_nat_ge C
  have hw' : ∀ᶠ i in p.filter, Weight (Φ r i n) d C' := by
    have hd := hV.decided (P := fun t i (k : ℕ) ↦ Weight (E t i k) d C')
      (Expansion.weight hE (Fn.const d) (Scalar.of_nat (Fn.const C'))) p.ultra ht n
    refine (hd.resolve_right fun h' ↦ ?_).mono fun i hi ↦ ?_
    · obtain ⟨i, h₁, h₂⟩ := (hw.and_eventually h').exists
      exact h₂ (h₁.mono le_rfl hC)
    simp only [Φ, hrt]
    exact hi.carry _
  have ht' := (represent_covers (hu := p.ultra) (F := Φ) r).tight hw'
  have hp := hV.projection hΦ hπ hr (hu := p.ultra) hw'
  have harg j : ZFSet.pair c₂ (joinArg r j) ∈ S :=
    a.pair hc₂ (a.pair hr (a.nat (zfNat_mem_omega j)))
  have hval j i : seq g (ZFSet.pair c₂ (joinArg r j)) i = seq v r (π i j) :=
    (hg₂ _ (a.pair hr (a.nat (zfNat_mem_omega j))) i).trans (hpos r hr i j)
  have hWT : W ⊆ T := fun z hz ↦ (hW z hz).elim (fun h ↦ hω h) fun ⟨x, hx, i, he⟩ ↦
    he ▸ hT x hx i
  have hclear : p.Clear W := by
    intro z hz ⟨x, hx⟩
    rcases hW z hz with h' | ⟨x', hx', i, rfl⟩
    · exact ProperIteration.pair_notMem_omega (hx ▸ h')
    exact hc x' hx' i ⟨x, hx⟩
  choose y hy using fun j ↦ (p.unique hga (harg j)).exists
  have hyi : Function.Injective y := by
    intro j k he
    by_contra hne
    have := p.identify hga hga (harg j) (harg k) (hy j).1 (hy j).2 (he ▸ (hy k).2) hclear
      (fun i ↦ hval j i ▸ hb.pool hr _) (fun i ↦ hval k i ▸ hb.pool hr _)
    obtain ⟨i, h₁, h₂⟩ := (this.and (hd j k hne)).exists
    exact h₂ (hb.inj hr (by rw [← hval, ← hval, h₁]))
  have hmove : ∀ᶠ i in p.filter, ∀ j, seq v r (τ r i j) = seq f (joinArg t j) i := by
    refine hinj.mono fun i hi j ↦ ?_
    have hh k : seq v r (slot v r (seq f (joinArg (unpack r).2 k) i)) = seq f (joinArg t k) i := by
      rw [hrt]
      exact seq_slot (hl k i)
    have hi' : Function.Injective fun j ↦ slot v r (seq f (joinArg (unpack r).2 j) i) :=
      fun j k he ↦ hi ((hh j).symm.trans ((congrArg (seq v r) he).trans (hh k)))
    simp only [τ, embed, dite_eq_left hi']
    exact hh j
  refine ⟨⟨seq v r, hb.inj hr⟩, τ r, π, ⟨y, hyi⟩, projected p.ultra Φ (represent p.ultra Φ) r n,
    hmove, fun a ↦ ⟨hWT (hb.pool hr a), hclear _ (hb.pool hr a)⟩,
    fun j ↦ ⟨(hy j).1, g, _, hga, harg j, (hy j).2, hval j⟩, ?_, ?_, ?_⟩
  · simpa only [Φ, hrt] using hp
  · simpa only [Φ, hrt] using ht'
  have key := hp.commutes hd.separates ht' hw' (z := signs Z v r) (z' := assignment Z ∘ y)
    (hd.agrees (fun j ↦ ?_) _) (p.vanishes hg hb hr (h.available v hv hb.toArray)
      (h.known e₁ heN heB) (e := e₁) fun i ↦ ?_)
  · refine key.congr' (hmove.mono fun i hi ↦ ?_)
    simp only [Φ, hrt]
    rw [value_carry]
    congr 1
    funext j
    exact congrArg (assignment Z) (hi j)
  · refine (p.holds hg hga (harg j) (hy j).1 (hy j).2 (fun i ↦ hval j i ▸ hb.pool hr _)
      (h.available g hgN hga)).mono fun i hi ↦ ?_
    rw [hval] at hi
    simpa [signs_eq, assignment] using hi
  exact he₁ i

/-- The values of a convergent and uniformly tight family of tables at the signs of names
converge to the value of the limit at the signs of the labels. -/
theorem tendsto_series (hf : f ∈ N) (hfa : Array S B f) (hg : g ∈ N) (hgB : g ∈ B)
    (hω : ZFSet.omega ⊆ T) (hT : ∀ x ∈ S, ∀ i, seq f x i ∈ T)
    (hc : ∀ x ∈ S, ∀ i, ¬ HasTag p.k (seq f x i)) (ht : t ∈ S)
    (hinj : ∀ᶠ i in p.filter, Function.Injective fun j ↦ seq f (joinArg t j) i)
    {l : ℕ → ZFSet.{u}} (hl : ∀ j, l j ∈ S ∧ p.Label f (joinArg t j) (l j))
    {d : ℕ} {C : ℝ} (hw : ∃ᶠ i in p.filter, Weight (series g (joinArg t i)) d C)
    {G : Series ℕ}
    (hG : ∀ m, Tendsto (fun i ↦ series g (joinArg t i) m) p.filter (𝓝 (G m)))
    (hs : ∀ ε > 0, ∃ K : Finset (Finset ℕ), ∀ᶠ i in p.filter, ∀ m ∉ K,
      |series g (joinArg t i) m| < ε) :
    Tendsto (fun i ↦ value (series g (joinArg t i))
      (assignment Z ∘ fun j ↦ seq f (joinArg t j) i)) p.filter
      (𝓝 (value G (assignment Z ∘ l))) := by
  have a := p.frame.alg
  have := h.numerical
  have hE : h.lang.Expansion fun t _ (i : ℕ) ↦ series g (joinArg t i) :=
    read_series (m := h.lang) (section_of_mem h.model h.space h.algebra a hg hgB)
  have hE : h.lang.Expansion fun t _ (s : ℕ × ℕ) ↦ series g (joinArg t s.1) :=
    Expansion.comp (F := fun t _ i ↦ series g (joinArg t i)) hE Simple.id.fst.fn
  obtain ⟨w, τ, π, u, H, hτ, hwc, hu, hH, hHt, hlim⟩ :=
    h.exists_limit (E := fun t i _ ↦ series g (joinArg t i)) hf hfa hω hT hc hE ht hinj (n := 0) hw
  have harg j := arg_mem a ht j
  have hclear j : ∀ᶠ i in p.filter, ¬ HasTag p.k (seq f (joinArg t j) i) :=
    .of_forall fun i ↦ hc _ (harg j) i
  have hli : Function.Injective l := by
    intro j k he
    have := (p.label_eq_iff hfa hfa (harg j) (harg k) (hl j).1 (hl k).1 (hl j).2 (hl k).2
      (hclear j) (hclear k)).mp he
    obtain ⟨i, h₁, h₂⟩ := (this.and hinj).exists
    exact h₂ h₁
  have himg : (fun i (m : Finset ℕ) ↦ m.map (τ i)) = imageVar fun i ↦ τ i := by
    funext i m
    exact Finset.map_eq_image ..
  have hp := himg ▸ Projects.carried (σ := fun _ m ↦ m) hG τ
  have ht' := himg ▸ Tight.carried (D := p.filter) (σ := fun _ m ↦ m)
    (F := fun i ↦ series g (joinArg t i)) (by
      intro ε hε
      obtain ⟨K, hK⟩ := hs ε hε
      exact ⟨K, hK.mono fun i hi m hm ↦ ⟨m, by_contra fun h' ↦ (hi m h').not_ge hm, rfl⟩⟩) τ
  have he : carry ⟨l, hli⟩ G = carry u H := by
    refine Projects.canonical hp hH ht' hHt fun m n ↦ eventually_image_eq fun j _ k _ ↦ ?_
    obtain ⟨huk, g', x, hg', hx, hlab, hval⟩ := hu k
    have h' := p.label_eq_iff hfa hg' (harg j) hx (hl j).1 huk (hl j).2 hlab (hclear j)
      (.of_forall fun i ↦ hval i ▸ (hwc _).2)
    have hdec : (∀ᶠ i in p.filter, seq f (joinArg t j) i = seq g' x i) ∨
        ∀ᶠ i in p.filter, ¬ seq f (joinArg t j) i = seq g' x i := by
      have hfV := trans p.stored.tests hfa.mem
      have hgV := trans p.stored.tests hg'.mem
      have hSV := p.stored.domain
      have hxV := trans hSV hx
      have hjV := trans hSV (harg j)
      have hA : ZFSet.sep (fun i ↦ ∃ y ∈ S, ZFSet.pair (ZFSet.pair (joinArg t j) i) y ∈ f ∧
          ZFSet.pair (ZFSet.pair x i) y ∈ g') ZFSet.omega ∈ V := by
        generalize joinArg t j = b at *
        exact sep_mem_of_definable (by zfdef) omega_mem
      have hh (i : ℕ) : seq f (joinArg t j) i = seq g' x i ↔ zfNat i ∈
          ZFSet.sep (fun i ↦ ∃ y ∈ S, ZFSet.pair (ZFSet.pair (joinArg t j) i) y ∈ f ∧
            ZFSet.pair (ZFSet.pair x i) y ∈ g') ZFSet.omega := by
        rw [ZFSet.mem_sep, and_iff_right (zfNat_mem_omega i)]
        have h₁ y := hfa.at_iff (z := y) (harg j) (zfNat_mem_omega i)
        have h₂ y := hg'.at_iff (z := y) hx (zfNat_mem_omega i)
        exact ⟨fun h ↦ ⟨_, hfa.seq_mem (harg j) i, (h₁ _).mpr rfl, (h₂ _).mpr h.symm⟩,
          fun ⟨y, _, h, h'⟩ ↦ ((h₁ y).mp h).trans ((h₂ y).mp h').symm⟩
      exact (decides p.ultra hA ZFSet.sep_subset).imp (roll_iff p.ultra hh).mpr
        (roll_iff p.ultra fun i ↦ not_congr (hh i)).mpr
    have hiff : ∀ᶠ i in p.filter, seq f (joinArg t j) i = seq g' x i ↔ l j = u k := by
      rcases hdec with hd | hd
      · exact hd.mono fun i hi ↦ iff_of_true hi (h'.mpr hd)
      refine hd.mono fun i hi ↦ iff_of_false hi fun he ↦ ?_
      obtain ⟨i, h₁, h₂⟩ := ((h'.mp he).and hd).exists
      exact h₂ h₁
    filter_upwards [hiff, hτ] with i hi hτ
    rw [← hτ, hval, w.injective.eq_iff] at hi
    exact hi
  have := value_carry (p := ⟨l, hli⟩) G (assignment Z)
  rw [he, value_carry] at this
  exact this ▸ hlim

end Station.Within

end TopologyByExample.Forcing.CaptureSmall
