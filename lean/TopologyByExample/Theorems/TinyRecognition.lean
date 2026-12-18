/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Operators.SparseTwin001
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.SierpinskiProduct
import Mathlib.Topology.AlexandrovDiscrete

/-!
# Recognising the spaces on two and three points

The six off-diagonal entries of the specialisation relation determine a topology on three
labelled points. The separation and connectedness tests determine these entries up to permutation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.SmallCardinalities

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem pair_not_t0 : ¬T0Space SampleTrivialResolutions.TwoPointIndiscrete := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne SampleTrivialResolutions.TwoPointIndiscrete
  exact hab (Inseparable.all a b).eq

private theorem sierpinski_not_t1 : ¬T1Space Prop := by
  intro h
  exact (SierpinskiProduct.true_specializes False).eq ▸ trivial

/-- The two-point T₁ space is discrete. -/
theorem pair_discrete [Nontrivial X] (h : ¬3 ≤ #X) [T1Space X] : Nonempty (X ≃ₜ Bool) := by
  rcases classify_pair h with hd | e | e
  · exact hd
  · exact (pair_not_t0 e.some.t0Space).elim
  · exact (sierpinski_not_t1 e.some.t1Space).elim

/-- The two-point T₀ space which fails T₁ is Sierpiński space. -/
theorem pair_sierpinski [Nontrivial X] (h : ¬3 ≤ #X) [T0Space X] (hn : ¬T1Space X) :
    Nonempty (X ≃ₜ Prop) := by
  rcases classify_pair h with e | e | hs
  · exact (hn e.some.symm.t1Space).elim
  · exact (pair_not_t0 e.some.t0Space).elim
  · exact hs

/-- The two-point space which fails T₀ is indiscrete. -/
theorem pair_indiscrete [Nontrivial X] (h : ¬3 ≤ #X) (hn : ¬T0Space X) :
    Nonempty (X ≃ₜ SampleTrivialResolutions.TwoPointIndiscrete) := by
  rcases classify_pair h with e | hi | e
  · exact (hn e.some.symm.t0Space).elim
  · exact hi
  · exact (hn e.some.symm.t0Space).elim

private structure Triple {A : Type*} (a b c : A) : Prop where
  ab : a ≠ b
  ac : a ≠ c
  bc : b ≠ c
  cases : ∀ x : A, x = a ∨ x = b ∨ x = c

private theorem triple_exists {A : Type*} (hl : 3 ≤ #A) (hu : ¬4 ≤ #A) :
    ∃ a b c : A, Triple a b c := by
  have he : #A = 3 := by
    refine le_antisymm (le_of_not_gt ?_) hl
    intro h
    apply hu
    rw [← Order.succ_le_iff, (by norm_cast : Order.succ (3 : Cardinal) = 4)] at h
    exact h
  obtain ⟨e⟩ := mk_eq_nat_iff (n := 3) |>.mp (by simpa using he)
  refine ⟨e.symm 0, e.symm 1, e.symm 2, e.symm.injective.ne (by decide),
    e.symm.injective.ne (by decide), e.symm.injective.ne (by decide), ?_⟩
  intro x
  obtain ⟨i, rfl⟩ := e.symm.surjective x
  fin_cases i <;> simp

variable {a b c : X} {d e f : Y}

omit [TopologicalSpace X] in
private theorem Triple.finite (h : Triple a b c) : Finite X := by
  apply Set.finite_univ_iff.mp
  exact (Set.finite_singleton c |>.insert b |>.insert a).subset fun x _ ↦ h.cases x

omit [TopologicalSpace X] in
private theorem Triple.all (h : Triple a b c) (P : X → Prop) :
    (∀ x, P x) ↔ P a ∧ P b ∧ P c := by
  refine ⟨fun hp ↦ ⟨hp a, hp b, hp c⟩, ?_⟩
  rintro ⟨ha, hb, hc⟩ x
  rcases h.cases x with rfl | rfl | rfl <;> assumption

omit [TopologicalSpace X] in
private theorem Triple.ex (h : Triple a b c) (P : X → Prop) :
    (∃ x, P x) ↔ P a ∨ P b ∨ P c := by
  simp only [← not_forall_not, h.all, not_and_or, not_not]

private def Diagram (a b c : X) (p q r s t u : Prop) : Prop :=
  (a ⤳ b ↔ p) ∧ (a ⤳ c ↔ q) ∧ (b ⤳ a ↔ r) ∧
    (b ⤳ c ↔ s) ∧ (c ⤳ a ↔ t) ∧ (c ⤳ b ↔ u)

private def Realises (X : Type*) [TopologicalSpace X] (p q r s t u : Prop) : Prop :=
  ∃ a b c : X, Triple a b c ∧ Diagram a b c p q r s t u

variable {p q r s t u : Prop}

private theorem triple_match (h : Triple a b c) (k : Triple d e f)
    (hx : Diagram a b c p q r s t u) (hy : Diagram d e f p q r s t u) :
    ∃ g : X ≃ₜ Y, g a = d ∧ g b = e ∧ g c = f := by
  classical
  have := h.finite
  have := k.finite
  let g (x : X) := if x = a then d else if x = b then e else f
  let j (y : Y) := if y = d then a else if y = e then b else c
  have ga : g a = d := ite_eq_left rfl
  have gb : g b = e := by simp [g, h.ab.symm]
  have gc : g c = f := by simp [g, h.ac.symm, h.bc.symm]
  have jd : j d = a := ite_eq_left rfl
  have je : j e = b := by simp [j, k.ab.symm]
  have jf : j f = c := by simp [j, k.ac.symm, k.bc.symm]
  have jl : Function.LeftInverse j g := by
    intro x
    rcases h.cases x with rfl | rfl | rfl <;> simp only [ga, gb, gc, jd, je, jf]
  have gl : Function.LeftInverse g j := by
    intro y
    rcases k.cases y with rfl | rfl | rfl <;> simp only [ga, gb, gc, jd, je, jf]
  have hs (x y : X) : g x ⤳ g y ↔ x ⤳ y := by
    unfold Diagram at hx hy
    rcases h.cases x with rfl | rfl | rfl <;> rcases h.cases y with rfl | rfl | rfl <;>
      simp only [ga, gb, gc, specializes_refl] <;> grind only
  refine ⟨⟨⟨g, j, jl, gl⟩, ?_, ?_⟩, ga, gb, gc⟩
  · exact continuous_def.mpr fun _ ho ↦ isOpen_iff_forall_specializes.mpr fun x y hxy ↦
      ((hs x y).mpr hxy).mem_open ho
  · apply continuous_def.mpr
    intro U ho
    exact isOpen_iff_forall_specializes.mpr fun x y hxy ↦
      ((hs (j x) (j y)).mp (by rwa [gl x, gl y])).mem_open ho

private theorem Realises.matching (hx : Realises X p q r s t u)
    (hy : Realises Y p q r s t u) : Nonempty (X ≃ₜ Y) := by
  obtain ⟨a, b, c, h, hx⟩ := hx
  obtain ⟨d, e, f, k, hy⟩ := hy
  obtain ⟨g, _⟩ := triple_match h k hx hy
  exact ⟨g⟩

private theorem Triple.reorder (h : Triple a b c)
    (hd : Diagram a b c p q r s t u ∨ Diagram a c b p q r s t u ∨
      Diagram b a c p q r s t u ∨ Diagram b c a p q r s t u ∨
      Diagram c a b p q r s t u ∨ Diagram c b a p q r s t u) :
    Realises X p q r s t u := by
  rcases hd with hd | hd | hd | hd | hd | hd
  · exact ⟨a, b, c, h, hd⟩
  · exact ⟨a, c, b, ⟨h.ac, h.ab, h.bc.symm, by rw [h.all]; simp⟩, hd⟩
  · exact ⟨b, a, c, ⟨h.ab.symm, h.bc, h.ac, by rw [h.all]; simp⟩, hd⟩
  · exact ⟨b, c, a, ⟨h.bc, h.ab.symm, h.ac.symm, by rw [h.all]; simp⟩, hd⟩
  · exact ⟨c, a, b, ⟨h.ac.symm, h.bc.symm, h.ab, by rw [h.all]; simp⟩, hd⟩
  · exact ⟨c, b, a, ⟨h.bc.symm, h.ac.symm, h.ab.symm, by rw [h.all]; simp⟩, hd⟩

private theorem Triple.transitive (_ : Triple a b c) :
    (a ⤳ b → b ⤳ c → a ⤳ c) ∧ (a ⤳ c → c ⤳ b → a ⤳ b) ∧
    (b ⤳ a → a ⤳ c → b ⤳ c) ∧ (b ⤳ c → c ⤳ a → b ⤳ a) ∧
    (c ⤳ a → a ⤳ b → c ⤳ b) ∧ (c ⤳ b → b ⤳ a → c ⤳ a) :=
  ⟨Specializes.trans, Specializes.trans, Specializes.trans, Specializes.trans,
    Specializes.trans, Specializes.trans⟩

private theorem Triple.tzero (h : Triple a b c) : T0Space X ↔
    ¬(a ⤳ b ∧ b ⤳ a) ∧ ¬(a ⤳ c ∧ c ⤳ a) ∧ ¬(b ⤳ c ∧ c ⤳ b) := by
  simp only [t0Space_iff_inseparable, h.all, inseparable_iff_specializes_and,
    h.ab, h.ac, h.bc, h.ab.symm, h.ac.symm, h.bc.symm]
  grind only

private theorem Triple.tone (h : Triple a b c) : T1Space X ↔
    ¬a ⤳ b ∧ ¬a ⤳ c ∧ ¬b ⤳ a ∧ ¬b ⤳ c ∧ ¬c ⤳ a ∧ ¬c ⤳ b := by
  simp only [t1Space_iff_specializes_imp_eq, h.all, h.ab, h.ac, h.bc,
    h.ab.symm, h.ac.symm, h.bc.symm]
  grind only

private theorem Triple.indiscrete (h : Triple a b c) : IndiscreteTopology X ↔
    a ⤳ b ∧ a ⤳ c ∧ b ⤳ a ∧ b ⤳ c ∧ c ⤳ a ∧ c ⤳ b := by
  simp only [indiscrete_iff_forall_inseparable, h.all, inseparable_iff_specializes_and,
    specializes_refl]
  grind only

private theorem Triple.isolated (h : Triple a b c) : HasIsolatedPoint X ↔
    (¬b ⤳ a ∧ ¬c ⤳ a) ∨ (¬a ⤳ b ∧ ¬c ⤳ b) ∨ (¬a ⤳ c ∧ ¬b ⤳ c) := by
  have := h.finite
  have hs (x : X) : IsOpen ({x} : Set X) ↔ ∀ y, y ⤳ x → y = x := by
    simp [isOpen_iff_forall_specializes]
  simp only [hasIsolatedPoint_iff, h.ex, hs, h.all, h.ab, h.ac, h.bc,
    h.ab.symm, h.ac.symm, h.bc.symm]
  grind only

private theorem Triple.hyper (h : Triple a b c) : PreirreducibleSpace X ↔
    (a ⤳ b ∧ a ⤳ c) ∨ (b ⤳ a ∧ b ⤳ c) ∨ (c ⤳ a ∧ c ⤳ b) := by
  have := h.finite
  suffices PreirreducibleSpace X ↔ ∃ x : X, ∀ y, x ⤳ y by
    simpa only [h.ex, h.all, specializes_refl, true_and, and_true] using this
  refine ⟨fun hp ↦ ?_, fun ⟨x, hx⟩ ↦ preirreducibleSpace_of_forall_specializes x hx⟩
  have meet (x y : X) : ∃ z, z ⤳ x ∧ z ⤳ y := by
    have ho (p : X) : IsOpen {q | q ⤳ p} :=
      isOpen_iff_forall_specializes.mpr fun _ _ ht hq ↦ ht.trans hq
    exact nonempty_preirreducible_inter (ho x) (ho y)
      ⟨x, specializes_rfl⟩ ⟨y, specializes_rfl⟩
  obtain ⟨x, ha, hb⟩ := meet a b
  obtain ⟨y, hx, hc⟩ := meet x c
  exact ⟨y, (h.all _).mpr ⟨hx.trans ha, hx.trans hb, hc⟩⟩

private theorem Triple.ultra (h : Triple a b c) : UltraconnectedSpace X ↔
    (b ⤳ a ∧ c ⤳ a) ∨ (a ⤳ b ∧ c ⤳ b) ∨ (a ⤳ c ∧ b ⤳ c) := by
  have := h.finite
  have : Nonempty X := ⟨a⟩
  suffices UltraconnectedSpace X ↔ ∃ x : X, ∀ y, y ⤳ x by
    simpa only [h.ex, h.all, specializes_refl, true_and, and_true] using this
  exact ⟨fun _ ↦ exists_forall_specializes_of_compactSpace_of_ultraconnectedSpace,
    fun ⟨x, hx⟩ ↦ ultraconnectedSpace_iff_exists_specializes.mpr fun y z ↦ ⟨x, hx y, hx z⟩⟩

private theorem Triple.connected (h : Triple a b c) : PreconnectedSpace X ↔
    (a ⤳ b ∨ b ⤳ a ∨ a ⤳ c ∨ c ⤳ a) ∧ (b ⤳ a ∨ a ⤳ b ∨ b ⤳ c ∨ c ⤳ b) ∧
    (c ⤳ a ∨ a ⤳ c ∨ c ⤳ b ∨ b ⤳ c) := by
  have := h.finite
  constructor
  · intro hc
    have adj (x y : X) (hne : x ≠ y) : ∃ z, z ≠ x ∧ (x ⤳ z ∨ z ⤳ x) := by
      by_contra! hn
      have hs : IsClopen ({x} : Set X) := by
        constructor
        · apply isOpen_compl_iff.mp
          exact isOpen_iff_forall_specializes.mpr fun u v huv hv (hu : u = x) ↦
            (hn v hv).1 (hu ▸ huv)
        · refine isOpen_iff_forall_specializes.mpr fun u v huv (hv : v = x) ↦ ?_
          exact by_contra fun hu ↦ (hn u hu).2 (hv ▸ huv)
      have hy : y ∈ ({x} : Set X) := hs.eq_univ (singleton_nonempty x) ▸ mem_univ y
      exact hne (mem_singleton_iff.mp hy).symm
    have ha := adj a b h.ab
    have hb := adj b c h.bc
    have hc' := adj c a h.ac.symm
    simp only [h.ex, ne_eq, not_true_eq_false, false_and] at ha hb hc'
    grind only
  · intro hc
    apply preconnectedSpace_iff_clopen.mpr
    intro U hu
    have key : ∀ x y : X, x ⤳ y → (x ∈ U ↔ y ∈ U) :=
      fun _ _ ht ↦ ⟨ht.mem_closed hu.1, ht.mem_open hu.2⟩
    simp only [Set.eq_empty_iff_forall_notMem, Set.eq_univ_iff_forall, h.all] at key ⊢
    grind only

private def PairDiagram (X : Type*) [TopologicalSpace X] (s u : Prop) : Prop :=
  ∃ x y : X, x ≠ y ∧ (∀ z, z = x ∨ z = y) ∧ (x ⤳ y ↔ s) ∧ (y ⤳ x ↔ u)

private theorem bool_pair : PairDiagram Bool False False :=
  ⟨false, true, by decide, by decide, by simp [specializes_iff_eq], by simp [specializes_iff_eq]⟩

private theorem indiscrete_pair : PairDiagram (WithTopology Bool ⊤) True True := by
  let g := (WithTopology.equiv Bool ⊤).symm
  refine ⟨g false, g true, g.injective.ne (by decide), ?_,
    iff_true_intro (Inseparable.all _ _).specializes,
    iff_true_intro (Inseparable.all _ _).specializes⟩
  intro z
  obtain ⟨b, rfl⟩ := g.surjective z
  cases b <;> simp

private theorem prop_pair : PairDiagram Prop True False := by
  refine ⟨True, False, by simp, fun z ↦ ?_,
    iff_true_intro (SierpinskiProduct.true_specializes False), iff_false_intro fun h ↦ ?_⟩
  · by_cases hz : z <;> simp [hz]
  · exact (show False = True from h.mem_open isOpen_singleton_true rfl).symm ▸ trivial

private theorem PairDiagram.sum (h : PairDiagram X s u) :
    Realises (Unit ⊕ X) False False False s False u := by
  obtain ⟨x, y, hxy, hall, h₁, h₂⟩ := h
  have hl (z : X) : ¬(Sum.inl () : Unit ⊕ X) ⤳ Sum.inr z := by
    intro hs
    obtain ⟨w, hw⟩ := hs.mem_open isOpen_range_inr (mem_range_self z)
    cases hw
  have hr (z : X) : ¬(Sum.inr z : Unit ⊕ X) ⤳ Sum.inl () := by
    intro hs
    obtain ⟨w, hw⟩ := hs.mem_open isOpen_range_inl (mem_range_self ())
    cases hw
  refine ⟨Sum.inl (), Sum.inr x, Sum.inr y, ⟨by simp, by simp, by simp [hxy], ?_⟩,
    iff_false_intro (hl x), iff_false_intro (hl y), iff_false_intro (hr x),
    IsEmbedding.inr.isInducing.specializes_iff.trans h₁, iff_false_intro (hr y),
    IsEmbedding.inr.isInducing.specializes_iff.trans h₂⟩
  rintro (z | z)
  · simp
  · simpa using hall z

open ClosedExtension in
private theorem PairDiagram.closed (h : PairDiagram X s u) :
    Realises (ClosedExtension X) True True False s False u := by
  obtain ⟨x, y, hxy, hall, h₁, h₂⟩ := h
  refine ⟨point, x, y, ⟨point_ne_some _, point_ne_some _, some_injective.ne hxy, ?_⟩,
    iff_true_intro (point_specializes _), iff_true_intro (point_specializes _),
    iff_false_intro (not_some_specializes_point _),
    isEmbedding_some.isInducing.specializes_iff.trans h₁,
    iff_false_intro (not_some_specializes_point _),
    isEmbedding_some.isInducing.specializes_iff.trans h₂⟩
  intro z
  cases z with
  | point => exact Or.inl rfl
  | coe z => simpa using hall z

open OpenExtension in
private theorem PairDiagram.opened (h : PairDiagram X s u) :
    Realises (OpenExtension X) False False True s True u := by
  obtain ⟨x, y, hxy, hall, h₁, h₂⟩ := h
  refine ⟨point, x, y, ⟨point_ne_some _, point_ne_some _, some_injective.ne hxy, ?_⟩,
    by simp [point_specializes_iff], by simp [point_specializes_iff],
    iff_true_intro (specializes_point _), some_specializes_some_iff.trans h₁,
    iff_true_intro (specializes_point _), some_specializes_some_iff.trans h₂⟩
  intro z
  cases z with
  | point => exact Or.inl rfl
  | coe z => simpa using hall z

private theorem chain_diagram :
    Realises (WithUpper (Fin 3)) True True False True False False := by
  let g : Fin 3 ≃ WithUpper (Fin 3) := WithUpper.toUpper
  refine ⟨g 2, g 1, g 0, ⟨g.injective.ne (by decide), g.injective.ne (by decide),
    g.injective.ne (by decide), ?_⟩, ?_⟩
  · intro z
    obtain ⟨i, rfl⟩ := g.surjective z
    fin_cases i <;> simp
  · simp only [Diagram, IsUpper.specializes_iff]
    decide

private theorem Triple.discreteDiagram [T1Space X] (h : Triple a b c) :
    Realises X False False False False False False :=
  ⟨a, b, c, h, by simp [Diagram, specializes_iff_eq, h.ab, h.ac, h.bc, h.ab.symm,
    h.ac.symm, h.bc.symm]⟩

private theorem Triple.indiscreteDiagram [IndiscreteTopology X] (h : Triple a b c) :
    Realises X True True True True True True :=
  ⟨a, b, c, h, by simpa only [Diagram, iff_true] using h.indiscrete.mp inferInstance⟩

/-- Every T₁ space on three points is discrete. -/
theorem triple_discrete (hl : 3 ≤ #X) (hu : ¬4 ≤ #X) [T1Space X] :
    Nonempty (X ≃ₜ ThreePointDiscrete) := by
  obtain ⟨a, b, c, h⟩ := triple_exists hl hu
  have k : Triple (0 : Fin 3) 1 2 := ⟨by decide, by decide, by decide, by decide⟩
  exact h.discreteDiagram.matching k.discreteDiagram

/-- Every indiscrete space on three points is homeomorphic to the indiscrete triple. -/
theorem triple_indiscrete (hl : 3 ≤ #X) (hu : ¬4 ≤ #X) [IndiscreteTopology X] :
    Nonempty (X ≃ₜ WithTopology (Fin 3) ⊤) := by
  obtain ⟨a, b, c, h⟩ := triple_exists hl hu
  let g := (WithTopology.equiv (Fin 3) ⊤).symm
  have k : Triple (g 0) (g 1) (g 2) := by
    refine ⟨g.injective.ne (by decide), g.injective.ne (by decide), g.injective.ne (by decide), ?_⟩
    intro z
    obtain ⟨i, rfl⟩ := g.surjective z
    fin_cases i <;> simp
  exact h.indiscreteDiagram.matching k.indiscreteDiagram

/-- A disconnected three-point T₀ space which fails T₁ splits off Sierpiński space. -/
theorem triple_sierpinski (hl : 3 ≤ #X) (hu : ¬4 ≤ #X) [ht : T0Space X]
    (hn : ¬T1Space X) (hc : ¬PreconnectedSpace X) : Nonempty (X ≃ₜ Unit ⊕ Prop) := by
  obtain ⟨a, b, c, h⟩ := triple_exists hl hu
  refine Realises.matching (h.reorder ?_) prop_pair.sum
  rw [h.tzero] at ht
  rw [h.tone] at hn
  rw [h.connected] at hc
  simp only [Diagram, iff_false, iff_true]
  grind only

/-- A disconnected three-point space which fails T₀ splits off an indiscrete pair. -/
theorem triple_plus_indiscrete (hl : 3 ≤ #X) (hu : ¬4 ≤ #X)
    (ht : ¬T0Space X) (hc : ¬PreconnectedSpace X) :
    Nonempty (X ≃ₜ Unit ⊕ WithTopology Bool ⊤) := by
  obtain ⟨a, b, c, h⟩ := triple_exists hl hu
  refine Realises.matching (h.reorder ?_) indiscrete_pair.sum
  rw [h.tzero] at ht
  rw [h.connected] at hc
  simp only [Diagram, iff_false, iff_true]
  grind only

/-- The three-point T₀ space with both connectedness extremes is a chain. -/
theorem triple_chain (hl : 3 ≤ #X) (hu : ¬4 ≤ #X) [ht : T0Space X]
    [hh : PreirreducibleSpace X] [hf : UltraconnectedSpace X] :
    Nonempty (X ≃ₜ WithUpper (Fin 3)) := by
  obtain ⟨a, b, c, h⟩ := triple_exists hl hu
  refine Realises.matching (h.reorder ?_) chain_diagram
  rw [h.tzero] at ht
  rw [h.hyper] at hh
  rw [h.ultra] at hf
  simp only [Diagram, iff_false, iff_true]
  grind only

/-- Hyperconnectedness alone among the two extremes gives the particular point topology. -/
theorem triple_particular (hl : 3 ≤ #X) (hu : ¬4 ≤ #X) [ht : T0Space X]
    [hh : PreirreducibleSpace X] (hf : ¬UltraconnectedSpace X) :
    Nonempty (X ≃ₜ ClosedExtension Bool) := by
  obtain ⟨a, b, c, h⟩ := triple_exists hl hu
  refine Realises.matching (h.reorder ?_) bool_pair.closed
  rw [h.tzero] at ht
  rw [h.hyper] at hh
  rw [h.ultra] at hf
  simp only [Diagram, iff_false, iff_true]
  grind only

/-- Ultraconnectedness alone among the two extremes gives the excluded point topology. -/
theorem triple_excluded (hl : 3 ≤ #X) (hu : ¬4 ≤ #X) [ht : T0Space X]
    [hf : UltraconnectedSpace X] (hh : ¬PreirreducibleSpace X) :
    Nonempty (X ≃ₜ OpenExtension Bool) := by
  obtain ⟨a, b, c, h⟩ := triple_exists hl hu
  refine Realises.matching (h.reorder ?_) bool_pair.opened
  rw [h.tzero] at ht
  rw [h.ultra] at hf
  rw [h.hyper] at hh
  simp only [Diagram, iff_false, iff_true]
  grind only

/-- In a connected triple failing T₀, an isolated point is the added point
of the closed extension of the indiscrete pair. -/
theorem triple_closed (hl : 3 ≤ #X) (hu : ¬4 ≤ #X) (ht : ¬T0Space X)
    [hc : PreconnectedSpace X] [hs : HasIsolatedPoint X] :
    Nonempty (X ≃ₜ ClosedExtension (WithTopology Bool ⊤)) := by
  obtain ⟨a, b, c, h⟩ := triple_exists hl hu
  refine Realises.matching (h.reorder ?_) indiscrete_pair.closed
  have tr := h.transitive
  rw [h.tzero] at ht
  rw [h.connected] at hc
  rw [h.isolated] at hs
  simp only [Diagram, iff_false, iff_true]
  grind only

/-- In the absence of an isolated point we get the open extension of the indiscrete pair. -/
theorem triple_open (hl : 3 ≤ #X) (hu : ¬4 ≤ #X)
    (hi : ¬IndiscreteTopology X) (hs : ¬HasIsolatedPoint X) :
    Nonempty (X ≃ₜ OpenExtension (WithTopology Bool ⊤)) := by
  obtain ⟨a, b, c, h⟩ := triple_exists hl hu
  refine Realises.matching (h.reorder ?_) indiscrete_pair.opened
  have tr := h.transitive
  rw [h.indiscrete] at hi
  rw [h.isolated] at hs
  simp only [Diagram, iff_false, iff_true]
  grind only

/-- Every connected three-point space has a generic or a focal point. -/
theorem triple_extremes (hl : 3 ≤ #X) (hu : ¬4 ≤ #X) [hc : PreconnectedSpace X]
    (hh : ¬PreirreducibleSpace X) : UltraconnectedSpace X := by
  obtain ⟨a, b, c, h⟩ := triple_exists hl hu
  have tr := h.transitive
  rw [h.connected] at hc
  rw [h.hyper] at hh
  rw [h.ultra]
  grind only

private theorem fix_generic [T0Space X] (ha : ∀ x, a ⤳ x) (g : X ≃ₜ X) : g a = a := by
  have h : g a ⤳ a := by simpa using (ha (g.symm a)).map g.continuous
  exact (inseparable_iff_specializes_and.mpr ⟨h, ha _⟩).eq

private theorem fix_focal [T0Space X] (ha : ∀ x, x ⤳ a) (g : X ≃ₜ X) : g a = a := by
  have h : a ⤳ g a := by simpa using (ha (g.symm a)).map g.continuous
  exact (inseparable_iff_specializes_and.mpr ⟨ha _, h⟩).eq

private theorem Triple.perm (h : Triple a b c) (g : X ≃ₜ X) (hg : g a = a) :
    (g b = b ∧ g c = c) ∨ (g b = c ∧ g c = b) := by
  have h₁ := g.injective.ne h.ab
  have h₂ := g.injective.ne h.ac
  have h₃ := g.injective.ne h.bc
  have hb := h.cases (g b)
  have hc := h.cases (g c)
  grind only

private theorem Triple.abelian (h : Triple a b c) (ha : ∀ g : X ≃ₜ X, g a = a) :
    AbelianHomeomorphismGroup X := by
  refine ⟨fun g j ↦ ?_⟩
  ext x
  change j (g x) = g (j x)
  rcases h.perm g (ha g) with ⟨gb, gc⟩ | ⟨gb, gc⟩ <;>
    rcases h.perm j (ha j) with ⟨jb, jc⟩ | ⟨jb, jc⟩ <;>
    rcases h.cases x with rfl | rfl | rfl <;> simp only [ha, gb, gc, jb, jc]

private theorem not_rigid_star (hx : Realises X p p q False q False) : ¬RigidSpace X := by
  obtain ⟨a, b, c, h, hx⟩ := hx
  have k : Triple a c b := ⟨h.ac, h.ab, h.bc.symm, by rw [h.all]; simp⟩
  have hy : Diagram a c b p p q False q False := by unfold Diagram at *; grind only
  obtain ⟨g, -, hg, -⟩ := triple_match h k hx hy
  intro hr
  rw [hr.out g] at hg
  exact h.bc hg

/-- The three-point chain is rigid. -/
theorem chain_rigid : RigidSpace (WithUpper (Fin 3)) := by
  obtain ⟨a, b, c, h, hd⟩ := chain_diagram
  simp only [Diagram, iff_true, iff_false] at hd
  have ha : ∀ x, a ⤳ x := (h.all _).mpr ⟨specializes_rfl, hd.1, hd.2.1⟩
  have hc : ∀ x, x ⤳ c := (h.all _).mpr ⟨hd.2.1, hd.2.2.2.1, specializes_rfl⟩
  refine ⟨fun g ↦ ?_⟩
  have ga := fix_generic ha g
  have gc := fix_focal hc g
  have gb := h.perm g ga
  have hbc := h.bc
  ext x
  change g x = x
  have hx := h.cases x
  grind only

/-- The three-point chain has an abelian homeomorphism group. -/
theorem chain_abelian : AbelianHomeomorphismGroup (WithUpper (Fin 3)) := by
  have := chain_rigid
  exact HomeoGroups.rigid_abelianHomeomorphismGroup

/-- In the particular point triple every homeomorphism fixes the particular point. -/
theorem particular_abelian : AbelianHomeomorphismGroup (ClosedExtension Bool) := by
  obtain ⟨a, b, c, h, hd⟩ := bool_pair.closed
  simp only [Diagram, iff_true, iff_false] at hd
  exact h.abelian (fix_generic ((h.all _).mpr ⟨specializes_rfl, hd.1, hd.2.1⟩))

/-- The two ordinary points of the particular point triple can be exchanged. -/
theorem particular_not_rigid : ¬RigidSpace (ClosedExtension Bool) :=
  not_rigid_star bool_pair.closed

/-- In the excluded point triple every homeomorphism fixes the excluded point. -/
theorem excluded_abelian : AbelianHomeomorphismGroup (OpenExtension Bool) := by
  obtain ⟨a, b, c, h, hd⟩ := bool_pair.opened
  simp only [Diagram, iff_true, iff_false] at hd
  exact h.abelian (fix_focal ((h.all _).mpr ⟨specializes_rfl, hd.2.2.1, hd.2.2.2.2.1⟩))

/-- The two ordinary points of the excluded point triple can be exchanged. -/
theorem excluded_not_rigid : ¬RigidSpace (OpenExtension Bool) :=
  not_rigid_star bool_pair.opened

end TopologyByExample.SmallCardinalities
