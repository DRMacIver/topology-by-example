/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TailSplits
public import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Topology.Separation.Connected
import Mathlib.Tactic

/-!
# The data for one step of the construction

We are given a map `π` from a compact zero-dimensional space `Z` onto a compact space `K` which is
injective except for the fibres over some closed sets `om e`. Such a fibre has exactly one point in
each of the disjoint clopen sets `sec e j`. We are also given two disjoint systems of partitions of
`K`, and a compact space `S` covered by finitely many closed sets `C c`.

From these data we build the zero-dimensional spaces `Zs s` and `Zt`, where the points on the
partitions are doubled, and the quotients `N i` of `Zs s`, where the points of one fibre over
`om e` are identified.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved

open ClosedUnions

/-- The data for one step of the construction. -/
structure Stack where
  /-- The zero-dimensional space. -/
  Z : Type
  /-- The base. -/
  K : Type
  /-- The index set of the families of exceptional fibres. -/
  E : Type
  /-- The index set of the closed cover. -/
  ι : Type
  /-- The space to be attached. -/
  S : Type
  [tZ : TopologicalSpace Z]
  [cZ : CompactSpace Z]
  [hZ : T2Space Z]
  [dZ : TotallyDisconnectedSpace Z]
  [tK : TopologicalSpace K]
  [cK : CompactSpace K]
  [hK : T2Space K]
  [fι : Finite ι]
  [tS : TopologicalSpace S]
  [cS : CompactSpace S]
  [hS : T2Space S]
  /-- The projection. -/
  π : Z → K
  /-- The sectors. -/
  sec : E → Option ι → Set Z
  /-- The exceptional sets. -/
  om : E → Set K
  /-- The partitions. -/
  P : Bool → ℕ → Bool → Set K
  /-- The cover. -/
  C : ι → Set S
  continuous_π : Continuous π
  surjective_π : Function.Surjective π
  isClopen_sec : ∀ e j, IsClopen (sec e j)
  disjoint_sec : ∀ e j j', j ≠ j' → Disjoint (sec e j) (sec e j')
  isClosed_om : ∀ e, IsClosed (om e)
  disjoint_om : ∀ e e', e ≠ e' → Disjoint (om e) (om e')
  exists_sec : ∀ e, ∀ p ∈ om e, ∀ j, ∃ z ∈ sec e j, π z = p
  mem_sec : ∀ e z, π z ∈ om e → ∃ j, z ∈ sec e j
  unique_sec : ∀ e j, ∀ z ∈ sec e j, ∀ z' ∈ sec e j, π z = π z' → π z ∈ om e → z = z'
  injOn_π : ∀ z z', π z = π z' → (∀ e, π z ∉ om e) → z = z'
  isClosed_P : ∀ s n b, IsClosed (P s n b)
  union_P : ∀ s n, P s n true ∪ P s n false = univ
  exists_P : ∀ s (A B : Set K), IsClosed A → IsClosed B → Disjoint A B →
    ∃ n, Disjoint (P s n true) B ∧ Disjoint (P s n false) A
  cut_P : ∀ s n, Cut 1 (P s n true ∩ P s n false)
  om_P : ∀ s n e, Disjoint (om e) (P s n true ∩ P s n false)
  P_P : ∀ n m, Disjoint (P true n true ∩ P true n false) (P false m true ∩ P false m false)
  isClosed_C : ∀ c, IsClosed (C c)
  iUnion_C : ⋃ c, C c = univ
  cut_C : ∀ c, Cut 2 (C c)

attribute [instance] Stack.tZ Stack.cZ Stack.hZ Stack.dZ Stack.tK Stack.cK Stack.hK Stack.fι
  Stack.tS Stack.cS Stack.hS

/-- The quotient of a compact Hausdorff space by a closed equivalence relation is Hausdorff. -/
theorem t2Space_quotient {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (s : Setoid X) (hs : IsClosed {p : X × X | s p.1 p.2}) : T2Space (Quotient s) := by
  have hq : IsClosedMap (Quotient.mk s) := by
    intro A hA
    rw [← isQuotientMap_quotient_mk'.isClosed_preimage]
    convert ((hs.inter (hA.preimage continuous_fst)).isCompact.image continuous_snd).isClosed
      using 1
    ext x
    constructor
    · rintro ⟨y, hy, h⟩
      exact ⟨(y, x), ⟨Quotient.exact h, hy⟩, rfl⟩
    · rintro ⟨⟨y, x'⟩, ⟨h, hy⟩, rfl⟩
      exact ⟨y, hy, Quotient.sound h⟩
  have : NormalSpace (Quotient s) := by
    refine ⟨fun A B hA hB hAB ↦ ?_⟩
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation (hA.preimage continuous_quotient_mk')
      (hB.preimage continuous_quotient_mk') (hAB.preimage _)
    refine ⟨(Quotient.mk s '' Uᶜ)ᶜ, (Quotient.mk s '' Vᶜ)ᶜ, (hq _ hU.isClosed_compl).isOpen_compl,
      (hq _ hV.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
    · rintro _ hx ⟨y, hy, rfl⟩
      exact hy (hAU hx)
    · rintro _ hx ⟨y, hy, rfl⟩
      exact hy (hBV hx)
    · refine Set.disjoint_left.2 fun x ↦ ?_
      induction x using Quotient.inductionOn with
      | h x =>
        intro h1 h2
        exact hUV.le_bot ⟨not_not.1 fun h ↦ h1 ⟨x, h, rfl⟩, not_not.1 fun h ↦ h2 ⟨x, h, rfl⟩⟩
  have : T1Space (Quotient s) := by
    refine ⟨fun x ↦ ?_⟩
    induction x using Quotient.inductionOn with
    | h x =>
      rw [← image_singleton]
      exact hq _ isClosed_singleton
  infer_instance

namespace Stack

variable (A : Stack)

/-- The space with the points on the partitions of one system doubled. -/
def splitSet (s : Bool) : Set (A.Z × (ℕ → Bool)) := {p | ∀ n, A.π p.1 ∈ A.P s n (p.2 n)}

/-- The space with the points on all partitions doubled. -/
def splitAll : Set (A.Z × (Bool → ℕ → Bool)) := {p | ∀ s n, A.π p.1 ∈ A.P s n (p.2 s n)}

/-- The space with the points on the partitions of one system doubled. -/
abbrev Zs (s : Bool) : Type := A.splitSet s

/-- The space with the points on all partitions doubled. -/
abbrev Zt : Type := A.splitAll

theorem isClosed_splitSet (s : Bool) : IsClosed (A.splitSet s) := by
  have h : A.splitSet s = ⋂ n, ⋃ b, {p | p.2 n = b} ∩ {p | A.π p.1 ∈ A.P s n b} := by
    ext p
    simp [splitSet]
  rw [h]
  refine isClosed_iInter fun n ↦ isClosed_iUnion_of_finite fun b ↦ ?_
  exact (isClosed_eq (by fun_prop) continuous_const).inter
    ((A.isClosed_P s n b).preimage (A.continuous_π.comp continuous_fst))

theorem isClosed_splitAll : IsClosed A.splitAll := by
  have h : A.splitAll = ⋂ s, ⋂ n, ⋃ b, {p | p.2 s n = b} ∩ {p | A.π p.1 ∈ A.P s n b} := by
    ext p
    simp [splitAll]
  rw [h]
  refine isClosed_iInter fun s ↦ isClosed_iInter fun n ↦ isClosed_iUnion_of_finite fun b ↦ ?_
  exact (isClosed_eq (by fun_prop) continuous_const).inter
    ((A.isClosed_P s n b).preimage (A.continuous_π.comp continuous_fst))

instance (s : Bool) : CompactSpace (A.Zs s) :=
  isCompact_iff_compactSpace.1 (A.isClosed_splitSet s).isCompact

instance : CompactSpace A.Zt := isCompact_iff_compactSpace.1 A.isClosed_splitAll.isCompact

theorem mem_P (s : Bool) (n : ℕ) (p : A.K) : ∃ b, p ∈ A.P s n b := by
  rcases (A.union_P s n).ge (mem_univ p) with h | h
  exacts [⟨_, h⟩, ⟨_, h⟩]

theorem sign_unique {s : Bool} {n : ℕ} {p : A.K} (h : p ∉ A.P s n true ∩ A.P s n false)
    {b b' : Bool} (hb : p ∈ A.P s n b) (hb' : p ∈ A.P s n b') : b = b' := by
  cases b <;> cases b' <;> first | rfl | exact (h ⟨hb, hb'⟩).elim | exact (h ⟨hb', hb⟩).elim

/-- The pieces: two for the systems of partitions, and one for each family of fibres. -/
abbrev Idx : Type := Bool ⊕ A.E

/-- The system of partitions used for a piece. -/
def side : A.Idx → Bool
  | .inl s => s
  | .inr _ => true

/-- The points over which the fibres are identified. -/
def gl : A.Idx → Set A.K
  | .inl _ => ∅
  | .inr e => A.om e

/-- The part of `Z` which carries the set `C c`. -/
def win : A.Idx → A.ι → Set A.Z
  | .inl _, _ => univ
  | .inr e, c => A.sec e none ∪ A.sec e (some c)

theorem isClosed_gl : ∀ i, IsClosed (A.gl i)
  | .inl _ => isClosed_empty
  | .inr e => A.isClosed_om e

theorem isClopen_win : ∀ i c, IsClopen (A.win i c)
  | .inl _, _ => isClopen_univ
  | .inr e, c => (A.isClopen_sec e none).union (A.isClopen_sec e (some c))

theorem gl_P (i : A.Idx) {p : A.K} (hp : p ∈ A.gl i) (s : Bool) (n : ℕ) :
    p ∉ A.P s n true ∩ A.P s n false := by
  cases i with
  | inl _ => exact hp.elim
  | inr e => exact fun h ↦ (A.om_P s n e).le_bot ⟨hp, h⟩

/-- The identification of the points of one fibre over `gl i`. -/
def rel (i : A.Idx) : Setoid (A.Zs (A.side i)) where
  r x y := x = y ∨ (A.π x.val.1 = A.π y.val.1 ∧ A.π x.val.1 ∈ A.gl i)
  iseqv := by
    refine ⟨fun x ↦ .inl rfl, ?_, ?_⟩
    · rintro x y (rfl | ⟨h1, h2⟩)
      · exact .inl rfl
      · exact .inr ⟨h1.symm, h1 ▸ h2⟩
    · rintro x y z (rfl | ⟨h1, h2⟩) (rfl | ⟨h3, h4⟩)
      · exact .inl rfl
      · exact .inr ⟨h3, h4⟩
      · exact .inr ⟨h1, h2⟩
      · exact .inr ⟨h1.trans h3, h2⟩

theorem sign_eq_of_rel {i : A.Idx} {x y : A.Zs (A.side i)} (h : A.rel i x y) :
    x.val.2 = y.val.2 := by
  rcases h with rfl | ⟨h1, h2⟩
  · rfl
  · funext n
    exact A.sign_unique (A.gl_P i h2 _ n) (x.property n) (h1 ▸ y.property n)

theorem π_eq_of_rel {i : A.Idx} {x y : A.Zs (A.side i)} (h : A.rel i x y) :
    A.π x.val.1 = A.π y.val.1 := by
  rcases h with rfl | ⟨h1, h2⟩
  exacts [rfl, h1]

/-- The quotient where the fibres over `gl i` are identified. -/
def N (i : A.Idx) : Type := Quotient (A.rel i)

instance (i : A.Idx) : TopologicalSpace (A.N i) :=
  inferInstanceAs (TopologicalSpace (Quotient (A.rel i)))

instance (i : A.Idx) : CompactSpace (A.N i) :=
  inferInstanceAs (CompactSpace (Quotient (A.rel i)))

instance (i : A.Idx) : T2Space (A.N i) := by
  refine t2Space_quotient (A.rel i) ?_
  have hc : Continuous fun x : A.Zs (A.side i) ↦ A.π x.val.1 := A.continuous_π.comp (by fun_prop)
  exact (isClosed_eq continuous_fst continuous_snd).union
    ((isClosed_eq (hc.comp continuous_fst) (hc.comp continuous_snd)).inter
      ((A.isClosed_gl i).preimage (hc.comp continuous_fst)))

/-- The quotient map. -/
def cls (i : A.Idx) (x : A.Zs (A.side i)) : A.N i := Quotient.mk (A.rel i) x

theorem continuous_cls (i : A.Idx) : Continuous (A.cls i) := continuous_quotient_mk'

theorem surjective_cls (i : A.Idx) : Function.Surjective (A.cls i) := Quotient.mk_surjective

theorem cls_eq {i : A.Idx} {x y : A.Zs (A.side i)} : A.cls i x = A.cls i y ↔
    x = y ∨ (A.π x.val.1 = A.π y.val.1 ∧ A.π x.val.1 ∈ A.gl i) := Quotient.eq (r := A.rel i)

/-- The projection of the quotient. -/
def nu (i : A.Idx) : A.N i → A.K :=
  Quotient.lift (fun x ↦ A.π x.val.1) fun _ _ h ↦ A.π_eq_of_rel h

/-- The signs of the points of the quotient. -/
def sgn (i : A.Idx) : A.N i → ℕ → Bool :=
  Quotient.lift (fun x ↦ x.val.2) fun _ _ h ↦ A.sign_eq_of_rel h

@[simp] theorem nu_cls (i : A.Idx) (x) : A.nu i (A.cls i x) = A.π x.val.1 := rfl

@[simp] theorem sgn_cls (i : A.Idx) (x) : A.sgn i (A.cls i x) = x.val.2 := rfl

theorem continuous_nu (i : A.Idx) : Continuous (A.nu i) :=
  Continuous.quotient_lift (A.continuous_π.comp (by fun_prop)) _

theorem continuous_sgn (i : A.Idx) : Continuous (A.sgn i) :=
  Continuous.quotient_lift (by fun_prop) _

theorem nu_mem (i : A.Idx) (x : A.N i) (n : ℕ) : A.nu i x ∈ A.P (A.side i) n (A.sgn i x n) := by
  obtain ⟨x, rfl⟩ := A.surjective_cls i x
  exact x.property n

theorem finite_fibre (p : A.K) : (A.π ⁻¹' {p}).Finite := by
  by_cases h : ∃ e, p ∈ A.om e
  · have := A.fι
    obtain ⟨e, he⟩ := h
    choose z hz hzp using fun j ↦ A.exists_sec e p he j
    refine (finite_range z).subset fun y hy ↦ ?_
    have hy' : A.π y = p := hy
    obtain ⟨j, hj⟩ := A.mem_sec e y (hy' ▸ he)
    exact ⟨j, A.unique_sec e j _ (hz j) _ hj ((hzp j).trans hy'.symm) (hzp j ▸ he)⟩
  · push Not at h
    refine Set.Subsingleton.finite fun y hy z hz ↦ ?_
    have hy' : A.π y = p := hy
    have hz' : A.π z = p := hz
    exact A.injOn_π _ _ (hy'.trans hz'.symm) (hy' ▸ h)

instance (i : A.Idx) : TotallyDisconnectedSpace (A.N i) := by
  refine ⟨fun C _ hC ↦ ?_⟩
  by_contra hne
  rw [not_subsingleton_iff] at hne
  refine IsPreconnected.infinite_of_nontrivial hC hne ?_
  obtain ⟨x, hx⟩ := hne.nonempty
  have h1 : ∀ y ∈ C, A.sgn i y = A.sgn i x := fun y hy ↦
    (hC.image _ (A.continuous_sgn i).continuousOn).subsingleton (mem_image_of_mem _ hy)
      (mem_image_of_mem _ hx)
  have h2 : ∀ y ∈ C, A.nu i y = A.nu i x := by
    intro y hy
    by_contra h
    obtain ⟨n, hn1, hn2⟩ := A.exists_P (A.side i) {A.nu i y} {A.nu i x} isClosed_singleton
      isClosed_singleton (disjoint_singleton.2 h)
    have h3 := A.nu_mem i y n
    have h4 := A.nu_mem i x n
    rw [h1 y hy] at h3
    cases hs : A.sgn i x n
    · rw [hs] at h3
      exact hn2.le_bot ⟨h3, rfl⟩
    · rw [hs] at h4
      exact hn1.le_bot ⟨h4, rfl⟩
  have h3 : {q : A.Zs (A.side i) | A.π q.val.1 = A.nu i x ∧ q.val.2 = A.sgn i x}.Finite := by
    refine Set.Finite.of_finite_image (f := fun q ↦ q.val.1) ((A.finite_fibre (A.nu i x)).subset ?_)
      ?_
    · rintro _ ⟨q, hq, rfl⟩
      exact hq.1
    · intro q hq r hr h
      exact Subtype.ext (Prod.ext h (hq.2.trans hr.2.symm))
  refine (h3.image (A.cls i)).subset fun y hy ↦ ?_
  obtain ⟨q, rfl⟩ := A.surjective_cls i y
  exact ⟨q, ⟨h2 _ hy, h1 _ hy⟩, rfl⟩

end Stack

end TopologyByExample.OpenProblems.Resolved
