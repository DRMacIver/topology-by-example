/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.AlexandrovDiscrete
public import TopologyByExample.Theorems.RothbergerCompression
import all TopologyByExample.Theorems.RothbergerCompression
import all TopologyByExample.Theorems.CoverGames

/-!
# Selection games with arbitrary targets

The finite block argument works for any monotone winning condition on sets of labels.
For covers by labelled open sets one can transfer strategies in both directions between
a base and the entire topology. Giving an arbitrary family of targets the upper Vietoris
topology identifies its game with such a game on a base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

namespace Selection

universe u

variable {A : Type u} {D : Set A} {P : Set A → Prop} {r : Size} {m : Memory}

/-- ONE offers a nonempty set of allowed labels meeting the goal. -/
def Move (D : Set A) (P : Set A → Prop) (U : Set A) : Prop :=
  U.Nonempty ∧ U ⊆ D ∧ P U

/-- TWO chooses from the current offer, with the given size and information restrictions,
and the set of all labels chosen must meet the goal. -/
def Win (D : Set A) (P : Set A → Prop) (r : Size) (m : Memory) : Prop :=
  ∃ F : (ℕ → Set A) → ℕ → Set A,
    (∀ U V n, (∀ i, m.sees n i → U i = V i) → F U n = F V n) ∧
    ∀ U, (∀ n, Move D P (U n)) →
      (∀ n, F U n ⊆ U n ∧ r.allows (F U n)) ∧ P (⋃ n, F U n)

/-- Every rule for ONE admits a successful play of single choices.
States can encode all previous choices. -/
def Escapes (D : Set A) (P : Set A → Prop) : Prop :=
  ∀ {S : Type u} (U : S → Set A), (∀ s, Move D P (U s)) →
    ∀ (s₀ : S) (T : ∀ s, U s → S), ∃ (s : ℕ → S) (a : ∀ i, U (s i)),
      s 0 = s₀ ∧ (∀ n, s (n + 1) = T (s n) (a n)) ∧ P (range fun n ↦ (a n).val)

/-- Defeating every adaptive rule in particular gives a selection for every
sequence specified in advance. -/
theorem selection_of_escapes (h : Escapes D P) : Win D P .one .sequence := by
  classical
  have aux (V : ℕ → Set A) (hv : ∀ n, Move D P (V n)) :
      ∃ f : ℕ → Set A, (∀ n, f n ⊆ V n ∧ Size.one.allows (f n)) ∧ P (⋃ n, f n) := by
    obtain ⟨s, a, hs, ht, hp⟩ := h (fun i : ULift.{u} ℕ ↦ V i.down) (fun _ ↦ hv _)
      ⟨0⟩ (fun i _ ↦ ⟨i.down + 1⟩)
    have he (n : ℕ) : (s n).down = n := by
      induction n with
      | zero => rw [hs]
      | succ n ih => rw [ht]; exact congrArg Nat.succ ih
    refine ⟨fun n ↦ {(a n).val}, fun n ↦ ⟨singleton_subset_iff.mpr ?_, _, rfl⟩, ?_⟩
    · exact (show V (s n).down ⊆ V n by rw [he]) (a n).property
    rwa [iUnion_singleton_eq_range]
  choose! f hf hgoal using aux
  refine ⟨f, fun U V n he ↦ ?_, fun V hv ↦ ⟨hf V hv, hgoal V hv⟩⟩
  rw [show U = V from funext fun i ↦ he i trivial]

/-- Running a winning strategy against an adaptive rule produces a successful play. -/
theorem escapes_of_win (h : Win D P .one .history) : Escapes D P := by
  classical
  intro S U hu s₀ T
  obtain ⟨F, hg, hf⟩ := h
  have win (p : ℕ → S) := hf (U ∘ p) (fun _ ↦ hu _)
  choose a ha using fun p n ↦ ((win p).1 n).2
  have legal (p n) : a p n ∈ U (p n) :=
    ((win p).1 n).1 (by rw [ha]; exact rfl)
  let reply (p : ℕ → S) (n : ℕ) : U (p n) := ⟨a p n, legal p n⟩
  let p : ℕ → ℕ → S := Nat.rec (fun _ ↦ s₀) fun n q ↦
    Function.update q (n + 1) (T (q n) (reply q n))
  let s (n) := p n n
  have same (i n : ℕ) (hi : i ≤ n) : s i = p n i := by
    induction n, hi using Nat.le_induction with
    | base => rfl
    | succ n hi ih =>
      exact ih.trans (Function.update_of_ne (Nat.ne_of_lt (Nat.lt_succ_of_le hi)) _ _).symm
  refine ⟨s, fun n ↦ reply (p n) n, rfl, fun n ↦ Function.update_self _ _ _, ?_⟩
  have he (n : ℕ) : F (U ∘ s) n = {(reply (p n) n).val} :=
    (hg _ (U ∘ p n) n fun i hi ↦ congrArg U (same i n hi)).trans (ha _ _)
  have hp := (win s).2
  simpa only [he, iUnion_singleton_eq_range] using hp

open Compression

private theorem can_collect (he : Escapes D P)
    (H : {U // Move D P U} → Set A) (hs : ∀ c, H c ⊆ c.val) (hf : ∀ c, (H c).Finite) :
    Finishes Subtype.val H ∅ := by
  classical
  by_contra hno
  let S := {p : Set A // ¬ Finishes Subtype.val H p}
  have step (p : S) : ∃ c : {U // Move D P U}, ∀ a ∈ c.val,
      ¬ Finishes Subtype.val H (insert a p.val) := by
    by_contra! h
    exact p.property (finishes_of_step h)
  choose c hc using step
  let T (p : S) (a : (c p).val) : S := ⟨insert a.val p.val, hc p a.val a.property⟩
  obtain ⟨s, a, -, ht, hp⟩ := he (fun p ↦ (c p).val) (fun p ↦ (c p).property) ⟨∅, hno⟩ T
  let f (i : ℕ) := (a i).val
  have hd : range f ⊆ D := by
    rintro _ ⟨i, rfl⟩
    exact (c (s i)).property.2.1 (a i).property
  let b : {U // Move D P U} := ⟨range f, range_nonempty _, hd, hp⟩
  obtain ⟨n, hn⟩ := finite_before (f := f) (hf b) (hs b)
  have hmem (i n : ℕ) (hi : i < n) : f i ∈ (s n).val := by
    induction n, hi using Nat.le_induction with
    | base => rw [ht]; exact mem_insert _ _
    | succ m _ ih => rw [ht]; exact mem_insert_of_mem _ ih
  refine (s n).property (finishes_of_hit (fun u ↦ u.property.1) b (hn.trans ?_))
  rintro _ ⟨i, hi, rfl⟩
  exact hmem _ _ hi

/-- For any monotone goal, finite responses can be replaced by single choices
if every adaptive rule of ONE admits successful single choices. -/
theorem compress (hp : Monotone P) (he : Escapes D P) (hw : Win D P .fin .history) :
    Win D P .one .history := by
  classical
  let C := {U // Move D P U}
  rcases isEmpty_or_nonempty C with hn | hn
  · exact ⟨fun _ _ ↦ ∅, fun _ _ _ _ ↦ rfl, fun U hu ↦ isEmptyElim (α := C) ⟨U 0, hu 0⟩⟩
  obtain ⟨F, hF, hf⟩ := hw
  let M (p : ℕ → C) := F (fun n ↦ (p n).val)
  have hm (p q i) (h : ∀ j ≤ i, p j = q j) : M p i = M q i :=
    hF _ _ _ fun j hj ↦ congrArg Subtype.val (h j hj)
  have blocks (p : ℕ → C) (i : ℕ) :
      Nonempty (Block Subtype.val (fun c ↦ M (Function.update p i c) i)) := by
    refine block_of_finishes (can_collect he _ ?_ ?_)
    · intro c
      have h := ((hf (fun n ↦ (Function.update p i c n).val)
        (fun n ↦ (Function.update p i c n).property)).1 i).1
      rwa [Function.update_self] at h
    intro c
    exact ((hf (fun n ↦ (Function.update p i c n).val)
      (fun n ↦ (Function.update p i c n).property)).1 i).2
  obtain ⟨R, hr, hleg, hplay⟩ := combine Subtype.val M hm blocks
  let norm (U : Set A) : C := if h : Move D P U then ⟨U, h⟩ else Classical.arbitrary _
  refine ⟨fun U n ↦ {R (norm ∘ U) n}, fun U V n h ↦
    congrArg singleton (hr _ _ n fun i hi ↦ congrArg norm (h i hi)), fun U hu ↦ ⟨?_, ?_⟩⟩
  · intro n
    refine ⟨singleton_subset_iff.mpr ?_, _, rfl⟩
    simpa only [Function.comp_apply, norm, dite_eq_left (hu n)] using hleg (norm ∘ U) n
  obtain ⟨p, h⟩ := hplay (norm ∘ U)
  refine hp ?_ (hf (fun i ↦ (p i).val) (fun i ↦ (p i).property)).2
  intro y hy
  obtain ⟨i, rfl⟩ := h hy
  exact mem_iUnion.mpr ⟨i, rfl⟩

/-- For monotone goals, a single-choice win is equivalent to the conjunction
of a finite-choice win and the absence of a winning adaptive rule for ONE. -/
theorem single_iff (hp : Monotone P) :
    Win D P .one .history ↔ Escapes D P ∧ Win D P .fin .history := by
  refine ⟨fun h ↦ ⟨escapes_of_win h, ?_⟩, fun h ↦ compress hp h.1 h.2⟩
  obtain ⟨F, hg, hf⟩ := h
  refine ⟨F, hg, fun U hu ↦ ⟨fun n ↦ ⟨((hf U hu).1 n).1, ?_⟩, (hf U hu).2⟩⟩
  obtain ⟨a, he⟩ := ((hf U hu).1 n).2
  exact he.symm ▸ finite_singleton a

variable {Y : Type*} {B : A → Set Y}

/-- Cover every point by the sets assigned to selected labels. -/
def CoversBy (B : A → Set Y) (U : Set A) : Prop :=
  ∀ y, ∃ a ∈ U, y ∈ B a

private theorem sees_self (m : Memory) (n : ℕ) : m.sees n n := by
  cases m
  · trivial
  · exact le_rfl
  · exact Or.inl rfl
  · rfl

private theorem wins_of_point [TopologicalSpace Y] (ho : ∀ a ∈ D, IsOpen (B a))
    (hw : Wins .point r m Y) : Win D (CoversBy B) r m := by
  classical
  rcases isEmpty_or_nonempty A with he | he
  · exact ⟨fun _ _ ↦ ∅, fun _ _ _ _ ↦ rfl, fun _ hu ↦ isEmptyElim (hu 0).1.some⟩
  obtain ⟨F, hF, hf⟩ := hw.out
  choose! a ha hb using fun (U : Set A) V (h : V ∈ B '' U) ↦ h
  refine ⟨fun U n ↦ a (U n) '' F (Set.image B ∘ U) n, fun U V n h ↦ ?_,
    fun U hu ↦ ?_⟩
  · exact congrArg₂ (fun W S ↦ a W '' S) (h n (sees_self _ _))
      (hF (Set.image B ∘ U) (Set.image B ∘ V) n fun i hi ↦
        congrArg (Set.image B) (h i hi))
  have hleg (n : ℕ) : Legal .point (B '' U n) := by
    refine ⟨(hu n).1.image _, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ ⟨x, hx, rfl⟩
      exact ho _ ((hu n).2.1 hx)
    rintro _ ⟨y, rfl⟩
    obtain ⟨x, hx, hy⟩ := (hu n).2.2 y
    exact ⟨_, mem_image_of_mem _ hx, singleton_subset_iff.mpr hy⟩
  obtain ⟨hs, hc⟩ := hf (Set.image B ∘ U) hleg
  refine ⟨fun n ↦ ⟨?_, push_size _ (hs n).2⟩, fun y ↦ ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact ha _ _ ((hs n).1 hv)
  obtain ⟨v, hv, hy⟩ := hc {y} ⟨y, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  refine ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hn⟩, ?_⟩
  rw [hb _ _ ((hs n).1 hn)]
  exact hy rfl

/-- If the labelled opens refine all proper neighbourhoods, passing from labelled
covers to all open covers preserves each of the four information rules. Distinct
labels need not name distinct sets. -/
theorem win_iff_point [TopologicalSpace Y] (ho : ∀ a ∈ D, IsOpen (B a))
    (hb : ∀ W : Set Y, IsOpen W → W ≠ univ → ∀ y ∈ W, ∃ a ∈ D, y ∈ B a ∧ B a ⊆ W) :
    Win D (CoversBy B) r m ↔ Wins .point r m Y := by
  classical
  refine ⟨fun hw ↦ ?_, wins_of_point ho⟩
  let L (V : Set (Set Y)) := {a ∈ D | ∃ v ∈ V, B a ⊆ v}
  have refines (V : Set (Set Y)) (hv : Legal .point V) (h : univ ∉ V) :
      Move D (CoversBy B) (L V) := by
    have hc (y : Y) : ∃ a ∈ L V, y ∈ B a := by
      obtain ⟨v, hm, hy⟩ := pick y V hv
      obtain ⟨a, ha, ht, hs⟩ := hb v (hv.2.1 _ hm) (fun he ↦ h (he ▸ hm)) y hy
      exact ⟨a, ⟨ha, v, hm, hs⟩, ht⟩
    refine ⟨?_, fun _ ha ↦ ha.1, hc⟩
    obtain ⟨v, hm⟩ := hv.1
    obtain ⟨y, -⟩ := nonempty_compl.mpr (show v ≠ univ from fun he ↦ h (he ▸ hm))
    obtain ⟨a, ha, -⟩ := hc y
    exact ⟨a, ha⟩
  by_cases hn : ∃ U, Move D (CoversBy B) U
  · obtain ⟨U, hu⟩ := hn
    have hl (V : Set (Set Y)) (hv : Legal .point V) : Move D (CoversBy B) (L V) := by
      by_cases h : univ ∈ V
      · have hs : U ⊆ L V := fun a ha ↦ ⟨hu.2.1 ha, univ, h, subset_univ _⟩
        refine ⟨hu.1.mono hs, fun _ ha ↦ ha.1, fun y ↦ ?_⟩
        obtain ⟨a, ha, hy⟩ := hu.2.2 y
        exact ⟨a, hs ha, hy⟩
      exact refines V hv h
    obtain ⟨F, hF, hf⟩ := hw
    choose! v hv hs using fun V a (ha : a ∈ L V) ↦ ha.2
    refine ⟨fun V n ↦ v (V n) '' F (L ∘ V) n, fun V W n h ↦ ?_, fun V hV ↦ ?_⟩
    · exact congrArg₂ (fun A S ↦ v A '' S) (h n (sees_self _ _))
        (hF (L ∘ V) (L ∘ W) n fun i hi ↦ congrArg L (h i hi))
    obtain ⟨ht, hc⟩ := hf (L ∘ V) (fun n ↦ hl _ (hV n))
    refine ⟨fun n ↦ ⟨?_, push_size _ (ht n).2⟩, ?_⟩
    · rintro _ ⟨a, ha, rfl⟩
      exact hv _ _ ((ht n).1 ha)
    rintro _ ⟨y, rfl⟩
    obtain ⟨a, ha, hy⟩ := hc y
    obtain ⟨n, hm⟩ := mem_iUnion.mp ha
    exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hm⟩,
      singleton_subset_iff.mpr (hs _ _ ((ht n).1 hm) hy)⟩
  have hall (V : Set (Set Y)) (hv : Legal .point V) : univ ∈ V :=
    Classical.byContradiction fun h ↦ hn ⟨_, refines V hv h⟩
  refine ⟨fun _ _ ↦ {univ}, fun _ _ _ _ ↦ rfl, fun V hv ↦ ⟨fun n ↦
    ⟨singleton_subset_iff.mpr (hall _ (hv n)), ?_⟩, fun s _ ↦
    ⟨univ, mem_iUnion.mpr ⟨0, mem_singleton _⟩, subset_univ s⟩⟩⟩
  cases r with
  | one => exact ⟨_, rfl⟩
  | fin => exact finite_singleton _

/-- A fixed-sequence single selection on a labelled base defeats adaptive rules
presenting covers by these labels. -/
theorem escapes_of_selection [TopologicalSpace Y] (ho : ∀ a ∈ D, IsOpen (B a))
    (hb : ∀ W : Set Y, IsOpen W → W ≠ univ → ∀ y ∈ W, ∃ a ∈ D, y ∈ B a ∧ B a ⊆ W)
    (hw : Win D (CoversBy B) .one .sequence) : Escapes D (CoversBy B) := by
  classical
  intro S U hu s₀ T
  have h := (win_iff_point ho hb).mp hw
  obtain ⟨F, -, hf⟩ := hw
  have hsub (s : S) : ∃ f : ℕ → U s, ∀ y, ∃ n, y ∈ B (f n).val := by
    obtain ⟨hs, hc⟩ := hf (fun _ ↦ U s) (fun _ ↦ hu s)
    choose a ha using fun n ↦ (hs n).2
    refine ⟨fun n ↦ ⟨a n, (hs n).1 (by rw [ha]; exact rfl)⟩, fun y ↦ ?_⟩
    obtain ⟨x, hx, hy⟩ := hc y
    obtain ⟨n, hm⟩ := mem_iUnion.mp hx
    rw [ha, mem_singleton_iff] at hm
    subst x
    exact ⟨n, hy⟩
  choose a ha using hsub
  by_cases hne : Nonempty Y
  · obtain ⟨s, j, hs, ht, hc⟩ := adaptive_selection h hne (fun s i ↦ B (a s i).val)
      (fun s i ↦ ho _ ((hu s).2.1 (a s i).property)) ha (by intro h; cases h) s₀
      (fun s i ↦ T s (a s i))
    refine ⟨s, fun n ↦ a (s n) (j n), hs, ht, fun y ↦ ?_⟩
    obtain ⟨n, hn⟩ := hc y
    exact ⟨_, mem_range_self n, hn⟩
  exact ⟨Nat.rec s₀ fun _ s ↦ T s (a s 0), fun _ ↦ a _ 0, rfl, fun _ ↦ rfl,
    fun y ↦ (hne ⟨y⟩).elim⟩

/-- The full-history single-choice game on a labelled base is equivalent to
the conjunction of its selection principle and the full-history finite game. -/
theorem strategic_iff [TopologicalSpace Y] (ho : ∀ a ∈ D, IsOpen (B a))
    (hb : ∀ W : Set Y, IsOpen W → W ≠ univ → ∀ y ∈ W, ∃ a ∈ D, y ∈ B a ∧ B a ⊆ W) :
    Win D (CoversBy B) .one .history ↔
      Win D (CoversBy B) .one .sequence ∧ Win D (CoversBy B) .fin .history := by
  constructor
  · intro h
    have hw := (win_iff_point ho hb).mp h
    exact ⟨(win_iff_point ho hb).mpr hw.selection, (win_iff_point ho hb).mpr hw.finite⟩
  rintro ⟨hr, hm⟩
  refine compress ?_ (escapes_of_selection ho hb hr) hm
  intro U V hs hu y
  obtain ⟨a, ha, hy⟩ := hu y
  exact ⟨a, hs ha, hy⟩

end Selection

namespace Selection

variable {A Y : Type*} {D : Set A} {B : A → Set Y}

/-- It suffices that any two labels hitting a point admit a common refinement there.
The labelled sets need not cover, and the point set carries no given topology. -/
theorem strategic_iff_of_refinement
    (h : ∀ a ∈ D, ∀ b ∈ D, ∀ y ∈ B a ∩ B b, ∃ c ∈ D, y ∈ B c ∧ B c ⊆ B a ∩ B b) :
    Win D (CoversBy B) .one .history ↔
      Win D (CoversBy B) .one .sequence ∧ Win D (CoversBy B) .fin .history := by
  let : TopologicalSpace Y := {
    IsOpen := fun V ↦ V = univ ∨ ∀ y ∈ V, ∃ a ∈ D, y ∈ B a ∧ B a ⊆ V
    isOpen_univ := Or.inl rfl
    isOpen_inter := by
      rintro V W (rfl | hv) hw
      · rwa [univ_inter]
      rcases hw with rfl | hw
      · rw [inter_univ]
        exact Or.inr hv
      right
      rintro y ⟨hy, hy'⟩
      obtain ⟨a, ha, hya, hs⟩ := hv y hy
      obtain ⟨b, hb, hyb, ht⟩ := hw y hy'
      obtain ⟨c, hc, hyc, hu⟩ := h a ha b hb y ⟨hya, hyb⟩
      exact ⟨c, hc, hyc, hu.trans (inter_subset_inter hs ht)⟩
    isOpen_sUnion := by
      intro S hs
      by_cases hu : univ ∈ S
      · exact Or.inl (eq_univ_of_forall fun y ↦ mem_sUnion.mpr ⟨_, hu, mem_univ y⟩)
      right
      rintro y ⟨V, hv, hy⟩
      obtain ⟨a, ha, hya, hb⟩ :=
        (hs V hv).resolve_left (fun he ↦ hu (he ▸ hv)) y hy
      exact ⟨a, ha, hya, hb.trans (subset_sUnion_of_mem hv)⟩ }
  exact strategic_iff (fun a ha ↦ Or.inr fun _ hy ↦ ⟨a, ha, hy, subset_rfl⟩)
    (fun _ ho hn ↦ Or.resolve_left ho hn)

/-- The same strategy equivalence when every filter must contain a selected set.
Only binary intersection closure of the allowed sets is needed. -/
theorem filter_strategic_iff {X : Type*} {L : Set (Set X)}
    (h : ∀ U ∈ L, ∀ V ∈ L, U ∩ V ∈ L) (F : Y → Filter X) :
    let P := CoversBy (fun U : Set X ↦ {y | U ∈ F y})
    Win L P .one .history ↔ Win L P .one .sequence ∧ Win L P .fin .history := by
  refine strategic_iff_of_refinement ?_
  rintro U hu V hv y ⟨hy, hy'⟩
  exact ⟨U ∩ V, h U hu V hv, Filter.inter_mem hy hy', fun _ hz ↦ Filter.inter_mem_iff.mp hz⟩

/-- A Markov strategy is equivalent to a sequence of regions covering all
points, each coverable in one turn against every offer. -/
theorem markov_iff {r : Size} :
    Win D (CoversBy B) r .current ↔
      ∃ E : ℕ → Set Y, (∀ y, ∃ n, y ∈ E n) ∧
        ∀ n U, Move D (CoversBy B) U → ∃ F ⊆ U, r.allows F ∧ ∀ y ∈ E n, ∃ a ∈ F, y ∈ B a := by
  classical
  constructor
  · rintro ⟨R, hg, hw⟩
    let E (n : ℕ) := {y | ∀ U, Move D (CoversBy B) U → ∃ a ∈ R (fun _ ↦ U) n, y ∈ B a}
    refine ⟨E, fun y ↦ ?_, fun n U hu ↦ ?_⟩
    · by_contra hn
      simp only [E, mem_ofPred_eq] at hn
      push Not at hn
      choose U hu hmiss using hn
      obtain ⟨a, ha, hy⟩ := (hw U hu).2 y
      obtain ⟨n, hm⟩ := mem_iUnion.mp ha
      have he := hg U (fun _ ↦ U n) n fun i hi ↦ congrArg U hi
      exact hmiss n a (he ▸ hm) hy
    obtain ⟨hs, hf⟩ := (hw (fun _ ↦ U) (fun _ ↦ hu)).1 n
    exact ⟨_, hs, hf, fun _ hy ↦ hy U hu⟩
  rintro ⟨E, hc, he⟩
  choose! F hs hf hg using he
  refine ⟨fun U n ↦ F n (U n), fun U V n h ↦ congrArg (F n) (h n rfl),
    fun U hu ↦ ⟨fun n ↦ ⟨hs n _ (hu n), hf n _ (hu n)⟩, fun y ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := hc y
  obtain ⟨a, ha, hy⟩ := hg n _ (hu n) _ hn
  exact ⟨a, mem_iUnion.mpr ⟨n, ha⟩, hy⟩

/-- A single-choice Markov win is equivalent to countably many points such
that every point belongs to all labelled sets containing one of them. -/
theorem markov_single_iff :
    Win D (CoversBy B) .one .current ↔
      ∃ S : Set Y, S.Countable ∧ ∀ y, ∃ z ∈ S, ∀ a ∈ D, z ∈ B a → y ∈ B a := by
  classical
  rw [markov_iff]
  cases isEmpty_or_nonempty Y with
  | inl he =>
    refine ⟨fun _ ↦ ⟨∅, countable_empty, isEmptyElim⟩, fun _ ↦
      ⟨fun _ ↦ ∅, isEmptyElim, fun _ U hu ↦ ?_⟩⟩
    obtain ⟨a, ha⟩ := hu.1
    exact ⟨{a}, singleton_subset_iff.mpr ha, ⟨a, rfl⟩, isEmptyElim⟩
  | inr he =>
    constructor
    · rintro ⟨E, hc, hh⟩
      have bound (n : ℕ) : ∃ z, ∀ a ∈ D, z ∈ B a → E n ⊆ B a := by
        by_contra! hn
        let U := {a ∈ D | ¬ E n ⊆ B a}
        have hcov (y : Y) : ∃ a ∈ U, y ∈ B a := by
          obtain ⟨a, ha, hy, hs⟩ := hn y
          exact ⟨a, ⟨ha, hs⟩, hy⟩
        obtain ⟨a, ha, -⟩ := hcov (Classical.arbitrary _)
        obtain ⟨F, hs, ⟨b, rfl⟩, hb⟩ := hh n U ⟨⟨a, ha⟩, fun _ h ↦ h.1, hcov⟩
        refine (hs (mem_singleton b)).2 fun y hy ↦ ?_
        obtain ⟨c, hc, hcy⟩ := hb y hy
        exact (mem_singleton_iff.mp hc) ▸ hcy
      choose z hz using bound
      refine ⟨range z, countable_range _, fun y ↦ ?_⟩
      obtain ⟨n, hn⟩ := hc y
      exact ⟨_, mem_range_self n, fun a ha h ↦ hz n a ha h hn⟩
    rintro ⟨S, hs, hc⟩
    obtain ⟨z, hz⟩ := countable_iff_exists_subset_range.mp hs
    refine ⟨fun n ↦ {y | ∀ a ∈ D, z n ∈ B a → y ∈ B a}, fun y ↦ ?_, fun n U hu ↦ ?_⟩
    · obtain ⟨b, hb, h⟩ := hc y
      obtain ⟨n, rfl⟩ := hz hb
      exact ⟨n, h⟩
    obtain ⟨a, ha, hm⟩ := hu.2.2 (z n)
    exact ⟨{a}, singleton_subset_iff.mpr ha, ⟨a, rfl⟩,
      fun _ hy ↦ ⟨a, mem_singleton _, hy a (hu.2.1 ha) hm⟩⟩

end Selection

namespace Targets

open Selection

variable {X : Type*} [TopologicalSpace X] {T : Set (Set X)} {ban : Prop}
  {r : Size} {m : Memory}

/-- The members of an arbitrary family, with the upper Vietoris topology. -/
structure Upper (T : Set (Set X)) where
  /-- The underlying set. -/
  val : Set X
  /-- Only members of the designated family are considered. -/
  mem : val ∈ T

/-- The targets swallowed by one open set. -/
def box (T : Set (Set X)) (U : Set X) : Set (Upper T) :=
  {K | K.val ⊆ U}

instance : TopologicalSpace (Upper T) where
  IsOpen V := ∀ K ∈ V, ∃ U : Set X, IsOpen U ∧ K.val ⊆ U ∧ box T U ⊆ V
  isOpen_univ _ _ := ⟨univ, isOpen_univ, subset_univ _, subset_univ _⟩
  isOpen_inter := by
    rintro V W hv hw K ⟨hk, hl⟩
    obtain ⟨U, hu, hku, hb⟩ := hv K hk
    obtain ⟨U', hu', hku', hb'⟩ := hw K hl
    refine ⟨U ∩ U', hu.inter hu', subset_inter hku hku', fun L h ↦ ?_⟩
    exact ⟨hb (Subset.trans h inter_subset_left), hb' (Subset.trans h inter_subset_right)⟩
  isOpen_sUnion := by
    rintro S h K ⟨V, hv, hk⟩
    obtain ⟨U, hu, hku, hb⟩ := h V hv K hk
    exact ⟨U, hu, hku, hb.trans (subset_sUnion_of_mem hv)⟩

/-- All open sets, excluding the whole space if the ban is in force. -/
def allowed (X : Type*) [TopologicalSpace X] (ban : Prop) : Set (Set X) :=
  {u | IsOpen u ∧ (ban → u ≠ univ)}

/-- TWO's game on open covers of a family of targets. Each target must be
contained in a single member of the cover. -/
def WinFor (T : Set (Set X)) (ban : Prop) (r : Size) (m : Memory) : Prop :=
  Win (allowed X ban) (CoversBy (box T)) r m

/-- The upper Vietoris topology has open boxes. -/
theorem isOpen_box {U : Set X} (ho : IsOpen U) : IsOpen (box T U) :=
  fun _ h ↦ ⟨U, ho, h, subset_rfl⟩

private theorem basis (W : Set (Upper T)) (ho : IsOpen W) (hne : W ≠ univ)
    (K : Upper T) (hk : K ∈ W) :
    ∃ U ∈ allowed X ban, K ∈ box T U ∧ box T U ⊆ W := by
  obtain ⟨U, hu, hs, hb⟩ := ho K hk
  refine ⟨U, ⟨hu, fun _ h ↦ ?_⟩, hs, hb⟩
  subst U
  exact hne (eq_univ_of_forall fun _ ↦ hb (subset_univ _))

/-- Passing to the upper Vietoris topology preserves both response sizes and
all four information rules, under either convention for whole-space moves. -/
theorem winFor_iff_upper :
    WinFor T ban r m ↔ Wins .point r m (Upper T) :=
  win_iff_point (fun _ h ↦ isOpen_box h.1) basis

/-- Excluding the whole space from offers does not change TWO's wins. -/
theorem ban_iff : WinFor T True r m ↔ WinFor T False r m :=
  winFor_iff_upper.trans winFor_iff_upper.symm

/-- A fixed-sequence selection suffices to defeat every adaptive offer rule. -/
theorem escapes (h : WinFor T ban .one .sequence) :
    Escapes (allowed X ban) (CoversBy (box T)) :=
  escapes_of_selection (D := allowed X ban) (B := box T) (fun _ hu ↦ isOpen_box hu.1) basis h

/-- Pawlikowski's equivalence for arbitrary families of targets. -/
theorem escapes_iff :
    Escapes (allowed X ban) (CoversBy (box T)) ↔ WinFor T ban .one .sequence :=
  ⟨selection_of_escapes, escapes⟩

/-- The finite-to-single equivalence holds for every family of targets. -/
theorem strategic_iff :
    WinFor T ban .one .history ↔ WinFor T ban .one .sequence ∧ WinFor T ban .fin .history :=
  Selection.strategic_iff (fun _ h ↦ isOpen_box h.1) basis

/-- Mutually cofinal families give the same games. -/
theorem cofinal_iff {T' : Set (Set X)}
    (h : ∀ K ∈ T, ∃ L ∈ T', K ⊆ L) (h' : ∀ L ∈ T', ∃ K ∈ T, L ⊆ K) :
    WinFor T ban r m ↔ WinFor T' ban r m := by
  have lift {S S' : Set (Set X)} (hs : ∀ K ∈ S, ∃ L ∈ S', K ⊆ L)
      (U : Set (Set X)) (hu : CoversBy (box S') U) : CoversBy (box S) U := by
    intro K
    obtain ⟨L, hl, hkl⟩ := hs K.val K.mem
    obtain ⟨u, hm, hl'⟩ := hu ⟨L, hl⟩
    exact ⟨u, hm, hkl.trans hl'⟩
  have he : CoversBy (box T) = CoversBy (box T') :=
    funext fun U ↦ propext ⟨lift h' U, lift h U⟩
  unfold WinFor
  rw [he]

/-- The three standard kinds are instances of the target-family game. -/
theorem kind_iff {k : Kind} :
    WinFor {K : Set X | k.target K} (k ≠ .point) r m ↔ Wins k r m X := by
  let T := {K : Set X | k.target K}
  have hc (U : Set (Set X)) : CoversBy (box T) U ↔ Covers k U :=
    ⟨fun h K hk ↦ h ⟨K, hk⟩, fun h K ↦ h K.val K.mem⟩
  have hl (U : Set (Set X)) :
      Move (allowed X (k ≠ .point)) (CoversBy (box T)) U ↔ Legal k U := by
    refine ⟨fun h ↦ ⟨h.1, fun _ hu ↦ (h.2.1 hu).1,
      fun hk hu ↦ (h.2.1 hu).2 hk rfl, (hc U).mp h.2.2⟩, fun h ↦
      ⟨h.1, fun u hu ↦ ⟨h.2.1 _ hu, fun hk he ↦ h.2.2.1 hk (he ▸ hu)⟩, (hc U).mpr h.2.2.2⟩⟩
  constructor
  · rintro ⟨F, hF, hf⟩
    refine ⟨F, hF, fun U hu ↦ ?_⟩
    obtain ⟨hs, hp⟩ := hf U fun n ↦ (hl _).mpr (hu n)
    exact ⟨hs, (hc _).mp hp⟩
  intro hw
  obtain ⟨F, hF, hf⟩ := hw.out
  refine ⟨F, hF, fun U hu ↦ ?_⟩
  obtain ⟨hs, hp⟩ := hf U fun n ↦ (hl _).mp (hu n)
  exact ⟨hs, (hc _).mpr hp⟩

/-- The specialization relation of the upper Vietoris topology tests containment
in the intersection of the open neighbourhoods of a target. -/
theorem specializes_iff {K L : Upper T} : K ⤳ L ↔ K.val ⊆ nhdsKer L.val := by
  rw [specializes_iff_forall_open]
  constructor
  · intro h x hx
    exact mem_nhdsKer.mpr fun U ho hu ↦
      (show K.val ⊆ U from h (box T U) (isOpen_box ho) hu) hx
  intro h W hw hl
  obtain ⟨U, ho, hs, hb⟩ := hw L hl
  exact hb (fun _ hx ↦ mem_nhdsKer.mp (h hx) _ ho hs)

/-- The one-choice Markov game is governed by countable cofinality up to
neighbourhood kernels, with no separation assumption. -/
theorem markov_iff :
    WinFor T ban .one .current ↔
      ∃ S ⊆ T, S.Countable ∧ ∀ K ∈ T, ∃ L ∈ S, K ⊆ nhdsKer L := by
  unfold WinFor
  rw [markov_single_iff]
  constructor
  · rintro ⟨S, hs, hc⟩
    refine ⟨Upper.val '' S, image_subset_iff.mpr (fun K _ ↦ K.mem),
      hs.image _, fun K hk ↦ ?_⟩
    obtain ⟨L, hl, he⟩ := hc ⟨K, hk⟩
    refine ⟨_, mem_image_of_mem _ hl, fun x hx ↦ mem_nhdsKer.mpr fun U ho hu ↦ ?_⟩
    by_cases h : U = univ
    · exact h.symm ▸ mem_univ x
    exact he U ⟨ho, fun _ ↦ h⟩ hu hx
  rintro ⟨S, hs, hcount, hc⟩
  have hi : Function.Injective (Upper.val : Upper T → Set X) := by
    rintro ⟨_, _⟩ ⟨_, _⟩ h
    cases h
    rfl
  refine ⟨Upper.val ⁻¹' S, hcount.preimage hi, fun K ↦ ?_⟩
  obtain ⟨L, hl, hk⟩ := hc _ K.mem
  exact ⟨⟨L, hs hl⟩, hl, fun U hu hm _ hx ↦ mem_nhdsKer.mp (hk hx) U hu.1 hm⟩

/-- In a T₁ space TWO wins the one-choice Markov game exactly when the
target family has a countable cofinal subfamily under inclusion. -/
theorem markov_t1_iff [T1Space X] :
    WinFor T ban .one .current ↔
      ∃ S ⊆ T, S.Countable ∧ ∀ K ∈ T, ∃ L ∈ S, K ⊆ L := by
  simp only [markov_iff, nhdsKer_eq_of_t1Space]

/-- Markov finite choices and full-history single choices need not give Markov
single choices, even on the one-point compactification of a discrete space. -/
theorem fort_obstruction [DiscreteTopology X] [Uncountable X] :
    Wins .point .fin .current (OnePoint X) ∧ Wins .point .one .history (OnePoint X) ∧
      ¬ Wins .point .one .current (OnePoint X) := by
  have : SigmaRelative (OnePoint X) := sigmaRelative_of_sigmaCompact
  refine ⟨markov_of_sigmaRelative, fort, fun h ↦ ?_⟩
  obtain ⟨S, hs, hcount, hc⟩ := markov_t1_iff.mp (kind_iff.mpr h)
  have hcov : (univ : Set (OnePoint X)) ⊆ ⋃₀ S := by
    intro x _
    obtain ⟨L, hl, hx⟩ := hc {x} ⟨x, rfl⟩
    exact mem_sUnion.mpr ⟨L, hl, hx rfl⟩
  have ht : (⋃₀ S).Countable := hcount.sUnion_iff.mpr (by
    intro K hk
    obtain ⟨x, rfl⟩ := hs hk
    exact countable_singleton _)
  have : Countable (OnePoint X) := countable_univ_iff.mp (ht.mono hcov)
  exact not_countable (OnePoint.coe_injective.countable : Countable X)

end Targets

end TopologyByExample.CoverGames
