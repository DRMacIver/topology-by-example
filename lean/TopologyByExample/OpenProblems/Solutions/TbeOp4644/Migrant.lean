/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.SetTheory.Cardinal.Order

/-!
# Countable closed migrant covers for free actions of finite groups

Let a finite group `G` act freely by homeomorphisms on a Hausdorff subparacompact space `X`. A set
`A` is *migrant* if `g • A` misses `A` for every `g ≠ 1`. We show that `X` is covered by countably
many closed migrant sets.

Every point has a migrant open neighbourhood, since the finitely many points of its orbit can be
separated by open sets. A *good family* is a discrete family of closed sets, each contained in a
migrant open set. Using subparacompactness, every good family `𝒦` extends to good families
`𝒦'ₘ` (`m ∈ ℕ`), each covering the union of `𝒦`, whose unions together cover `X`. Iterating along
finite sequences of natural numbers gives countably many good families such that every finite set,
in particular every orbit, lies in the union of one of them. Given a good family `𝒦`, fix a linear
order on its members; the points `x` whose whole orbit lies in the union of `𝒦` and whose own
member is the least among the members met by the orbit form a closed migrant set `E`, and every
orbit lying in the union of `𝒦` meets `E`. The translates of these sets form the cover.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4644

variable {X : Type*} [TopologicalSpace X]

/-- A family of sets is *discrete* if every point has an open neighbourhood meeting at most one
member of the family. -/
def Disc (𝒜 : Set (Set X)) : Prop :=
  ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧
    ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, (U ∩ A).Nonempty → (U ∩ B).Nonempty → A = B

namespace Disc

/-- A subfamily of a discrete family is discrete. -/
theorem mono {𝒜 ℬ : Set (Set X)} (h : Disc 𝒜) (hs : ℬ ⊆ 𝒜) : Disc ℬ := fun x => by
  obtain ⟨U, hU, hx, hd⟩ := h x
  exact ⟨U, hU, hx, fun A hA B hB => hd A (hs hA) B (hs hB)⟩

/-- Two members of a discrete family with a common point are equal. -/
theorem eq_of_mem {𝒜 : Set (Set X)} (h : Disc 𝒜) {A B : Set X} (hA : A ∈ 𝒜) (hB : B ∈ 𝒜)
    {x : X} (hxA : x ∈ A) (hxB : x ∈ B) : A = B := by
  obtain ⟨U, -, hx, hd⟩ := h x
  exact hd A hA B hB ⟨x, hx, hxA⟩ ⟨x, hx, hxB⟩

/-- A discrete family is locally finite. -/
theorem locallyFinite {𝒜 : Set (Set X)} (h : Disc 𝒜) :
    LocallyFinite ((↑) : 𝒜 → Set X) := fun x => by
  obtain ⟨U, hU, hx, hd⟩ := h x
  refine ⟨U, hU.mem_nhds hx, Set.Subsingleton.finite ?_⟩
  intro A hA B hB
  obtain ⟨y, hy1, hy2⟩ := hA
  obtain ⟨z, hz1, hz2⟩ := hB
  exact Subtype.ext (hd A A.property B B.property ⟨y, hy2, hy1⟩ ⟨z, hz2, hz1⟩)

/-- The union of a discrete family of closed sets is closed. -/
theorem isClosed_sUnion {𝒜 : Set (Set X)} (h : Disc 𝒜) (hc : ∀ A ∈ 𝒜, IsClosed A) :
    IsClosed (⋃₀ 𝒜) := by
  rw [sUnion_eq_iUnion]
  exact h.locallyFinite.isClosed_iUnion fun A => hc A A.property

end Disc

/-- A locally finite family of pairwise disjoint closed sets is discrete. -/
theorem disc_of_locallyFinite {𝒜 : Set (Set X)} (hc : ∀ A ∈ 𝒜, IsClosed A)
    (hp : ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, (A ∩ B).Nonempty → A = B)
    (hlf : ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧ {A | A ∈ 𝒜 ∧ (U ∩ A).Nonempty}.Finite) : Disc 𝒜 := by
  intro x
  obtain ⟨U, hU, hx, hfin⟩ := hlf x
  set S := {A | (A ∈ 𝒜 ∧ (U ∩ A).Nonempty) ∧ x ∉ A}
  have hS : S.Finite := hfin.subset fun A hA => hA.1
  refine ⟨U ∩ ⋂ A ∈ S, Aᶜ, hU.inter (hS.isOpen_biInter fun A hA => (hc A hA.1.1).isOpen_compl),
    ⟨hx, mem_iInter₂.2 fun A hA => hA.2⟩, ?_⟩
  have key : ∀ A ∈ 𝒜, ((U ∩ ⋂ A ∈ S, Aᶜ) ∩ A).Nonempty → x ∈ A := by
    rintro A hA ⟨y, ⟨hyU, hyI⟩, hyA⟩
    by_contra hxA
    exact (mem_iInter₂.1 hyI A ⟨⟨hA, y, hyU, hyA⟩, hxA⟩) hyA
  intro A hA B hB h1 h2
  exact hp A hA B hB ⟨x, key A hA h1, key B hB h2⟩

/-- Two members of a discrete indexed family with a common point have the same index. -/
theorem eq_of_isDiscreteFamily {ι : Type*} {F : ι → Set X} (h : IsDiscreteFamily F) {i j : ι}
    (hij : (F i ∩ F j).Nonempty) : i = j := by
  obtain ⟨y, hi, hj⟩ := hij
  obtain ⟨U, -, hy, hd⟩ := h y
  exact hd i j ⟨y, hy, hi⟩ ⟨y, hy, hj⟩

/-- A discrete indexed family is locally finite. -/
theorem locallyFinite_of_isDiscreteFamily {ι : Type*} {F : ι → Set X} (h : IsDiscreteFamily F) :
    LocallyFinite F := fun x => by
  obtain ⟨U, hU, hx, hd⟩ := h x
  refine ⟨U, hU.mem_nhds hx, Set.Subsingleton.finite ?_⟩
  intro i hi j hj
  obtain ⟨y, hy1, hy2⟩ := hi
  obtain ⟨z, hz1, hz2⟩ := hj
  exact hd i j ⟨y, hy2, hy1⟩ ⟨z, hz2, hz1⟩

variable {G : Type*} [Group G]

/-- A set `A` is *migrant* for an action `act` of `G` if `act g` maps no point of `A` into `A`
for `g ≠ 1`. -/
def Mig (act : G → X ≃ₜ X) (A : Set X) : Prop := ∀ g : G, g ≠ 1 → ∀ x ∈ A, act g x ∉ A

/-- A *good family*: a discrete family of closed sets, each contained in a migrant open set. -/
structure Good (act : G → X ≃ₜ X) (𝒦 : Set (Set X)) : Prop where
  /-- The family is discrete. -/
  disc : Disc 𝒦
  /-- Its members are closed. -/
  closed : ∀ P ∈ 𝒦, IsClosed P
  /-- Each member lies in a migrant open set. -/
  mig : ∀ P ∈ 𝒦, ∃ U, IsOpen U ∧ Mig act U ∧ P ⊆ U

/-- The empty family is good. -/
theorem good_empty (act : G → X ≃ₜ X) : Good act ∅ :=
  ⟨fun _ => ⟨univ, isOpen_univ, trivial, by simp⟩, by simp, by simp⟩

/-- For a free action of a finite group on a Hausdorff space, every point has a migrant open
neighbourhood. -/
theorem exists_mig_nhds [T2Space X] [Finite G] (act : G → X ≃ₜ X) (h1 : ∀ x, act 1 x = x)
    (hfree : ∀ g : G, g ≠ 1 → ∀ x, act g x ≠ x) (x : X) :
    ∃ U, IsOpen U ∧ Mig act U ∧ x ∈ U := by
  obtain ⟨V, hV, hdisj⟩ := (finite_range fun g : G => act g x).t2_separation
  refine ⟨⋂ g : G, act g ⁻¹' V (act g x),
    isOpen_iInter_of_finite fun g => (hV _).2.preimage (act g).continuous, ?_,
    mem_iInter.2 fun g => (hV _).1⟩
  intro h hh w hw hhw
  have a1 : act h w ∈ V (act h x) := mem_iInter.1 hw h
  have a2 : act 1 (act h w) ∈ V (act 1 x) := mem_iInter.1 hhw 1
  rw [h1, h1] at a2
  have hne : x ≠ act h x := (hfree h hh x).symm
  have hd : Disjoint (V x) (V (act h x)) :=
    hdisj ⟨1, h1 x⟩ (mem_range_self h) hne
  exact disjoint_left.1 hd a2 a1

/-- The extension step: a good family `𝒦` extends to good families `𝒦' m`, each covering the
union of `𝒦`, whose unions together cover the space. -/
theorem extend (act : G → X ≃ₜ X) (hsp : IsSubparacompact X)
    (hloc : ∀ x, ∃ U, IsOpen U ∧ Mig act U ∧ x ∈ U) {𝒦 : Set (Set X)} (h𝒦 : Good act 𝒦) :
    ∃ 𝒦' : ℕ → Set (Set X), (∀ m, Good act (𝒦' m) ∧ ⋃₀ 𝒦 ⊆ ⋃₀ 𝒦' m) ∧
      ∀ x, ∃ m, x ∈ ⋃₀ 𝒦' m := by
  classical
  have hDc : IsClosed (⋃₀ 𝒦) := h𝒦.disc.isClosed_sUnion h𝒦.closed
  choose! U hUo hUm hPU using h𝒦.mig
  set O : Set X → Set X := fun P => U P \ ⋃₀ (𝒦 \ {P}) with hO
  have hOo : ∀ P ∈ 𝒦, IsOpen (O P) := fun P hP =>
    (hUo P hP).sdiff ((h𝒦.disc.mono sdiff_subset).isClosed_sUnion fun A hA => h𝒦.closed A hA.1)
  have hPO : ∀ P ∈ 𝒦, P ⊆ O P := by
    intro P hP y hy
    refine ⟨hPU P hP hy, ?_⟩
    rintro ⟨Q, ⟨hQ, hQP⟩, hyQ⟩
    exact hQP (h𝒦.disc.eq_of_mem hQ hP hyQ hy)
  have hOQ : ∀ P ∈ 𝒦, ∀ Q ∈ 𝒦, ∀ y ∈ O P, y ∈ Q → Q = P := by
    intro P hP Q hQ y hy hyQ
    by_contra hne
    exact hy.2 ⟨Q, ⟨hQ, hne⟩, hyQ⟩
  let 𝒪 : Set (Set X) :=
    {V | (∃ P ∈ 𝒦, V = O P) ∨ ∃ W, IsOpen W ∧ Mig act W ∧ V = W \ ⋃₀ 𝒦}
  have h𝒪o : ∀ V ∈ 𝒪, IsOpen V := by
    rintro V (⟨P, hP, rfl⟩ | ⟨W, hW, -, rfl⟩)
    · exact hOo P hP
    · exact hW.sdiff hDc
  have h𝒪c : ⋃₀ 𝒪 = univ := by
    refine eq_univ_of_forall fun x => ?_
    by_cases hx : x ∈ ⋃₀ 𝒦
    · obtain ⟨P, hP, hxP⟩ := hx
      exact ⟨O P, Or.inl ⟨P, hP, rfl⟩, hPO P hP hxP⟩
    · obtain ⟨W, hW, hWm, hxW⟩ := hloc x
      exact ⟨W \ ⋃₀ 𝒦, Or.inr ⟨W, hW, hWm, rfl⟩, hxW, hx⟩
  obtain ⟨ι, F, hF, hcov⟩ := hsp 𝒪 h𝒪o h𝒪c
  have hlab : ∀ n i, ∃ o : Option (Set X), (∀ P, o = some P → P ∈ 𝒦 ∧ F n i ⊆ O P) ∧
      (o = none → ∃ W, IsOpen W ∧ Mig act W ∧ F n i ⊆ W \ ⋃₀ 𝒦) := by
    intro n i
    obtain ⟨V, hV, hFV⟩ := ((hF n).2 i).2
    rcases hV with ⟨P, hP, rfl⟩ | ⟨W, hW, hWm, rfl⟩
    · refine ⟨some P, ⟨fun Q hQ => ?_, fun h => by cases h⟩⟩
      obtain rfl := Option.some.inj hQ
      exact ⟨hP, hFV⟩
    · exact ⟨none, ⟨fun Q hQ => (by cases hQ), fun _ => ⟨W, hW, hWm, hFV⟩⟩⟩
  choose lab hlabs hlabn using hlab
  let A : ℕ → Set X → Set X := fun n P => P ∪ ⋃ i, ⋃ (_ : lab n i = some P), F n i
  let 𝒦' : ℕ → Set (Set X) := fun n => A n '' 𝒦 ∪ F n '' {i | lab n i = none}
  have hmemA : ∀ n P y, y ∈ A n P ↔ y ∈ P ∨ ∃ i, lab n i = some P ∧ y ∈ F n i := by
    intro n P y
    simp only [A, mem_union, mem_iUnion, exists_prop]
  have hFF : ∀ n i j, (F n i ∩ F n j).Nonempty → i = j := fun n i j h =>
    eq_of_isDiscreteFamily (hF n).1 h
  have hAc : ∀ n, ∀ P ∈ 𝒦, IsClosed (A n P) := by
    intro n P hP
    refine (h𝒦.closed P hP).union ?_
    refine LocallyFinite.isClosed_iUnion (f := fun i => ⋃ (_ : lab n i = some P), F n i)
      ((locallyFinite_of_isDiscreteFamily (hF n).1).subset
        fun i => iUnion_subset fun _ => subset_rfl) fun i => ?_
    by_cases h : lab n i = some P
    · simpa [h] using ((hF n).2 i).1
    · simp [h]
  have hmix : ∀ n, ∀ P ∈ 𝒦, ∀ j, lab n j = none → ∀ y, y ∈ A n P → y ∈ F n j → False := by
    intro n P hP j hj y hyA hyj
    obtain ⟨W, -, -, hsub⟩ := hlabn n j hj
    rcases (hmemA n P y).1 hyA with hyP | ⟨i, hi, hyi⟩
    · exact (hsub hyj).2 ⟨P, hP, hyP⟩
    · rw [hFF n i j ⟨y, hyi, hyj⟩, hj] at hi
      cases hi
  have hgood : ∀ n, Good act (𝒦' n) := by
    intro n
    have hc : ∀ B ∈ 𝒦' n, IsClosed B := by
      rintro B (⟨P, hP, rfl⟩ | ⟨i, -, rfl⟩)
      · exact hAc n P hP
      · exact ((hF n).2 i).1
    refine ⟨disc_of_locallyFinite hc ?_ ?_, hc, ?_⟩
    · rintro B (⟨P, hP, rfl⟩ | ⟨i, hi, rfl⟩) B' (⟨Q, hQ, rfl⟩ | ⟨j, hj, rfl⟩) ⟨y, hy, hy'⟩
      · suffices P = Q by rw [this]
        rcases (hmemA n P y).1 hy with hyP | ⟨i, hi, hyi⟩ <;>
          rcases (hmemA n Q y).1 hy' with hyQ | ⟨j, hj, hyj⟩
        · exact h𝒦.disc.eq_of_mem hP hQ hyP hyQ
        · exact hOQ Q hQ P hP y ((hlabs n j Q hj).2 hyj) hyP
        · exact (hOQ P hP Q hQ y ((hlabs n i P hi).2 hyi) hyQ).symm
        · rw [hFF n i j ⟨y, hyi, hyj⟩] at hi
          exact Option.some.inj (hi.symm.trans hj)
      · exact (hmix n P hP j hj y hy hy').elim
      · exact (hmix n Q hQ i hi y hy' hy).elim
      · rw [hFF n i j ⟨y, hy, hy'⟩]
    · intro x
      obtain ⟨U₁, hU₁, hx₁, hd₁⟩ := h𝒦.disc x
      obtain ⟨U₂, hU₂, hx₂, hd₂⟩ := (hF n).1 x
      refine ⟨U₁ ∩ U₂, hU₁.inter hU₂, ⟨hx₁, hx₂⟩, ?_⟩
      have s1 : {P | P ∈ 𝒦 ∧ (U₁ ∩ P).Nonempty}.Subsingleton := fun P hP Q hQ =>
        hd₁ P hP.1 Q hQ.1 hP.2 hQ.2
      have s2 : {P | ∃ i, lab n i = some P ∧ (U₂ ∩ F n i).Nonempty}.Subsingleton := by
        rintro P ⟨i, hi, hi'⟩ Q ⟨j, hj, hj'⟩
        rw [hd₂ i j hi' hj'] at hi
        exact Option.some.inj (hi.symm.trans hj)
      have s3 : {i | (U₂ ∩ F n i).Nonempty}.Subsingleton := fun i hi j hj => hd₂ i j hi hj
      refine (((s1.finite.image (A n)).union (s2.finite.image (A n))).union
        (s3.finite.image (F n))).subset ?_
      rintro B ⟨(⟨P, hP, rfl⟩ | ⟨i, -, rfl⟩), z, ⟨hz₁, hz₂⟩, hzB⟩
      · rcases (hmemA n P z).1 hzB with hzP | ⟨i, hi, hzi⟩
        · exact Or.inl (Or.inl ⟨P, ⟨hP, z, hz₁, hzP⟩, rfl⟩)
        · exact Or.inl (Or.inr ⟨P, ⟨i, hi, z, hz₂, hzi⟩, rfl⟩)
      · exact Or.inr ⟨i, ⟨z, hz₂, hzB⟩, rfl⟩
    · rintro B (⟨P, hP, rfl⟩ | ⟨i, hi, rfl⟩)
      · exact ⟨U P, hUo P hP, hUm P hP, union_subset (hPU P hP)
          (iUnion₂_subset fun i hi => (hlabs n i P hi).2.trans sdiff_subset)⟩
      · obtain ⟨W, hW, hWm, hsub⟩ := hlabn n i hi
        exact ⟨W, hW, hWm, hsub.trans sdiff_subset⟩
  refine ⟨𝒦', fun m => ⟨hgood m, ?_⟩, fun x => ?_⟩
  · rintro y ⟨P, hP, hyP⟩
    exact ⟨A m P, Or.inl ⟨P, hP, rfl⟩, Or.inl hyP⟩
  · have hx : x ∈ ⋃ n, ⋃ i, F n i := by rw [hcov]; trivial
    obtain ⟨n, i, hx⟩ : ∃ n i, x ∈ F n i := by simpa using hx
    refine ⟨n, ?_⟩
    cases h : lab n i with
    | none => exact ⟨F n i, Or.inr ⟨i, h, rfl⟩, hx⟩
    | some P =>
      exact ⟨A n P, Or.inl ⟨P, (hlabs n i P h).1, rfl⟩, (hmemA n P x).2 (Or.inr ⟨i, h, hx⟩)⟩

/-- One point of each orbit: for a good family `𝒦` there is a closed migrant set `E` meeting
every orbit that lies in the union of `𝒦`. -/
theorem exists_section [Finite G] (act : G → X ≃ₜ X) (h1 : ∀ x, act 1 x = x)
    (hmul : ∀ g h x, act (g * h) x = act g (act h x)) {𝒦 : Set (Set X)} (h𝒦 : Good act 𝒦) :
    ∃ E : Set X, IsClosed E ∧ Mig act E ∧
      ∀ x, (∀ g, act g x ∈ ⋃₀ 𝒦) → ∃ h, x ∈ act h '' E := by
  classical
  have hC : IsClosed (⋃₀ 𝒦) := h𝒦.disc.isClosed_sUnion h𝒦.closed
  have hmem : ∀ y ∈ ⋃₀ 𝒦, ∃ P ∈ 𝒦, y ∈ P := fun y hy => hy
  choose! mem hmem𝒦 hmemy using hmem
  have hmem_eq : ∀ y, ∀ P ∈ 𝒦, y ∈ P → mem y = P := fun y P hP hy =>
    h𝒦.disc.eq_of_mem (hmem𝒦 y ⟨P, hP, hy⟩) hP (hmemy y ⟨P, hP, hy⟩) hy
  let ι : Set X ↪ Cardinal := embeddingToCardinal
  let Z : Set X := {x | ∀ g, act g x ∈ ⋃₀ 𝒦}
  have hZ : IsClosed Z := by
    have : Z = ⋂ g, act g ⁻¹' ⋃₀ 𝒦 := by ext; simp [Z]
    rw [this]
    exact isClosed_iInter fun g => hC.preimage (act g).continuous
  have hZC : ∀ x ∈ Z, x ∈ ⋃₀ 𝒦 := fun x hx => by
    have := hx 1
    rwa [h1] at this
  let E : Set X := {x | x ∈ Z ∧ ∀ g, ι (mem x) ≤ ι (mem (act g x))}
  refine ⟨E, ?_, ?_, ?_⟩
  · let T : 𝒦 → Set X := fun P =>
      P.val ∩ Z ∩ ⋂ g, act g ⁻¹' ⋃₀ {Q | Q ∈ 𝒦 ∧ ι P.val ≤ ι Q}
    have hET : E = ⋃ P, T P := by
      ext x
      constructor
      · rintro ⟨hxZ, hle⟩
        have hxC := hZC x hxZ
        refine mem_iUnion.2 ⟨⟨mem x, hmem𝒦 x hxC⟩, ⟨hmemy x hxC, hxZ⟩, mem_iInter.2 fun g => ?_⟩
        exact ⟨mem (act g x), ⟨hmem𝒦 _ (hxZ g), hle g⟩, hmemy _ (hxZ g)⟩
      · intro hx
        obtain ⟨⟨P, hP⟩, ⟨hxP, hxZ⟩, hg⟩ := mem_iUnion.1 hx
        refine ⟨hxZ, fun g => ?_⟩
        obtain ⟨Q, ⟨hQ, hPQ⟩, hgQ⟩ := mem_iInter.1 hg g
        rw [hmem_eq x P hP hxP, hmem_eq _ Q hQ hgQ]
        exact hPQ
    rw [hET]
    refine LocallyFinite.isClosed_iUnion (f := T)
      (h𝒦.disc.locallyFinite.subset fun P => inter_subset_left.trans inter_subset_left)
      fun P => ?_
    exact ((h𝒦.closed P P.property).inter hZ).inter (isClosed_iInter fun g =>
      ((h𝒦.disc.mono (ℬ := {Q | Q ∈ 𝒦 ∧ ι P.val ≤ ι Q}) fun Q hQ => hQ.1).isClosed_sUnion
        fun Q hQ => h𝒦.closed Q hQ.1).preimage (act g).continuous)
  · rintro h hh x ⟨hxZ, hle⟩ ⟨hhxZ, hle'⟩
    have hxC := hZC x hxZ
    have hhxC := hZC _ hhxZ
    have e1 := hle h
    have e2 := hle' h⁻¹
    rw [← hmul, inv_mul_cancel, h1] at e2
    have heq : mem x = mem (act h x) := ι.injective (le_antisymm e1 e2)
    obtain ⟨W, -, hWm, hPW⟩ := h𝒦.mig _ (hmem𝒦 x hxC)
    have hx' : act h x ∈ mem x := by
      rw [heq]
      exact hmemy _ hhxC
    exact hWm h hh x (hPW (hmemy x hxC)) (hPW hx')
  · intro x hx
    obtain ⟨g₀, hg₀⟩ := Finite.exists_min fun g => ι (mem (act g x))
    refine ⟨g₀⁻¹, act g₀ x, ⟨fun g => ?_, fun g => ?_⟩, ?_⟩
    · rw [← hmul]
      exact hx _
    · rw [← hmul]
      exact hg₀ _
    · rw [← hmul, inv_mul_cancel, h1]

/-- A free action of a finite group on a Hausdorff subparacompact space admits a countable cover
by closed migrant sets. -/
theorem exists_countable_closed_migrant_cover [Finite G] [T2Space X] (act : G → X ≃ₜ X)
    (hsp : IsSubparacompact X) (h1 : ∀ x, act 1 x = x)
    (hmul : ∀ g h x, act (g * h) x = act g (act h x))
    (hfree : ∀ g : G, g ≠ 1 → ∀ x : X, act g x ≠ x) :
    ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ ∀ g : G, g ≠ 1 → Disjoint (act g '' F n) (F n)) ∧
      ⋃ n, F n = univ := by
  classical
  have hloc := exists_mig_nhds act h1 hfree
  have hext : ∀ 𝒦 : {𝒦 : Set (Set X) // Good act 𝒦},
      ∃ 𝒦' : ℕ → {𝒦 : Set (Set X) // Good act 𝒦},
        (∀ m, ⋃₀ 𝒦.val ⊆ ⋃₀ (𝒦' m).val) ∧ ∀ x, ∃ m, x ∈ ⋃₀ (𝒦' m).val := by
    rintro ⟨𝒦, h𝒦⟩
    obtain ⟨𝒦', h', hc⟩ := extend act hsp hloc h𝒦
    exact ⟨fun m => ⟨𝒦' m, (h' m).1⟩, fun m => (h' m).2, hc⟩
  choose ext hext₁ hext₂ using hext
  let K : List ℕ → {𝒦 : Set (Set X) // Good act 𝒦} := fun s =>
    s.foldl ext ⟨∅, good_empty act⟩
  have hK : ∀ s m, K (s ++ [m]) = ext (K s) m := fun s m => by
    simp [K, List.foldl_append]
  have htree : ∀ S : Finset X, ∃ s, (S : Set X) ⊆ ⋃₀ (K s).val := by
    intro S
    induction S using Finset.induction_on with
    | empty => exact ⟨[], by simp⟩
    | insert y S _ ih =>
      obtain ⟨s, hs⟩ := ih
      obtain ⟨m, hm⟩ := hext₂ (K s) y
      refine ⟨s ++ [m], ?_⟩
      rw [hK, Finset.coe_insert]
      exact insert_subset hm (hs.trans (hext₁ _ m))
  choose E hEc hEm hEcov using fun s => exists_section act h1 hmul (K s).property
  have : Fintype G := Fintype.ofFinite G
  obtain ⟨f, hf⟩ := exists_surjective_nat (List ℕ × G)
  refine ⟨fun n => act (f n).2 '' E (f n).1, fun n => ⟨?_, fun g hg => ?_⟩, ?_⟩
  · exact (act (f n).2).isClosedMap _ (hEc _)
  · set k := (f n).2
    rw [disjoint_left]
    rintro _ ⟨_, ⟨a, ha, rfl⟩, rfl⟩ ⟨b, hb, hab⟩
    have hne : k⁻¹ * g * k ≠ 1 := by
      intro h
      apply hg
      calc g = k * (k⁻¹ * g * k) * k⁻¹ := by group
        _ = 1 := by rw [h, mul_one, mul_inv_cancel]
    refine hEm _ (k⁻¹ * g * k) hne a ha ?_
    rw [hmul, hmul, ← hab, ← hmul, inv_mul_cancel, h1]
    exact hb
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨s, hs⟩ := htree (Finset.univ.image fun g => act g x)
    obtain ⟨h, hh⟩ := hEcov s x fun g => hs (by simp)
    obtain ⟨n, hn⟩ := hf (s, h)
    exact mem_iUnion.2 ⟨n, by rw [hn]; exact hh⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4644
