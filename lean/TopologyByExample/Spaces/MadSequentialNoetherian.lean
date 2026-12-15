/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Sequences
public import Mathlib.Order.Zorn
public import Mathlib.Data.Set.Card

/-!
# A Noetherian sequential space that is not Fréchet–Urysohn

Fix an infinite maximal almost disjoint family `𝒜` of infinite subsets of `ℕ`. The points are the
naturals, one point `b_A` for each `A ∈ 𝒜`, and one extra point `p`. A proper subset `C` is
closed when it contains only finitely many points `b_A`, contains `A` whenever it contains `b_A`,
and contains only finitely many naturals outside the sets `A` with `b_A ∈ C`. So the proper
closed sets are the finite unions of the sets `A ∪ {b_A}` and of finite sets of naturals and `p`.

* The space is Noetherian: along a strictly decreasing chain of closed sets the number of points
  `b_A`, and then the number of remaining naturals and of `p`, strictly decrease.
* It is sequential. Let `S` be sequentially closed. Distinct points `b_A` converge to every
  point, so if `S` contains infinitely many of them then `S` is everything. The constant
  sequence `b_A` converges to every point of `A`, so `S` contains `A` with `b_A`. And if
  infinitely many naturals of `S` lay outside the sets `A` with `b_A ∈ S`, by maximality
  infinitely many of them would lie in one `A ∈ 𝒜`, and enumerating them gives a sequence
  converging to `b_A`.
* It is not Fréchet–Urysohn: `p` lies in the closure of `ℕ`, but a sequence of naturals either
  has finite range, a closed set missing `p`, or by maximality meets some `A ∪ {b_A}`, a closed
  set missing `p`, infinitely often; either way it does not converge to `p`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MadSequentialNoetherian

/-! ### Maximal almost disjoint families -/

/-- A family of infinite, pairwise almost disjoint subsets of `ℕ`. -/
def IsAD (𝒜 : Set (Set ℕ)) : Prop :=
  (∀ A ∈ 𝒜, A.Infinite) ∧ 𝒜.Pairwise fun A B => (A ∩ B).Finite

/-- The columns of `ℕ ≃ ℕ × ℕ`. -/
def seed : Set (Set ℕ) := range fun k => range fun m => Nat.pair k m

/-- The columns form an almost disjoint family. -/
theorem seed_isAD : IsAD seed := by
  refine ⟨?_, ?_⟩
  · rintro _ ⟨k, rfl⟩
    exact infinite_range_of_injective fun a b h => by
      simpa using congrArg (fun x => (Nat.unpair x).2) h
  · rintro _ ⟨k, rfl⟩ _ ⟨l, rfl⟩ hne
    have hkl : k ≠ l := fun h => hne (h ▸ rfl)
    refine finite_empty.subset ?_
    rintro _ ⟨⟨m, rfl⟩, ⟨m', h⟩⟩
    have := congrArg (fun x => (Nat.unpair x).1) h
    simp only [Nat.unpair_pair] at this
    exact hkl this.symm

/-- There are infinitely many columns. -/
theorem seed_infinite : seed.Infinite := by
  refine infinite_range_of_injective fun k l h => ?_
  have : Nat.pair k 0 ∈ range fun m => Nat.pair l m := h ▸ ⟨0, rfl⟩
  obtain ⟨m, hm⟩ := this
  have := congrArg (fun x => (Nat.unpair x).1) hm
  exact (by simpa using this : l = k).symm

/-- A maximal almost disjoint family containing the columns. -/
theorem exists_mad : ∃ 𝒜 : Set (Set ℕ), IsAD 𝒜 ∧ seed ⊆ 𝒜 ∧
    ∀ R : Set ℕ, R.Infinite → ∃ A ∈ 𝒜, (R ∩ A).Infinite := by
  obtain ⟨M, hseed, hmax⟩ := zorn_subset_nonempty {𝒜 : Set (Set ℕ) | IsAD 𝒜 ∧ seed ⊆ 𝒜}
    (fun c hc hchain hne => by
      refine ⟨⋃₀ c, ⟨⟨fun A hA => ?_, fun A hA B hB hAB => ?_⟩, ?_⟩,
        fun s hs => subset_sUnion_of_mem hs⟩
      · obtain ⟨a, ha, hAa⟩ := mem_sUnion.1 hA
        exact (hc ha).1.1 A hAa
      · obtain ⟨a, ha, hAa⟩ := mem_sUnion.1 hA
        obtain ⟨b, hb, hBb⟩ := mem_sUnion.1 hB
        rcases hchain.total ha hb with hab | hba
        · exact (hc hb).1.2 (hab hAa) hBb hAB
        · exact (hc ha).1.2 hAa (hba hBb) hAB
      · obtain ⟨a, ha⟩ := hne
        exact (hc ha).2.trans (subset_sUnion_of_mem ha))
    seed ⟨seed_isAD, subset_rfl⟩
  refine ⟨M, hmax.prop.1, hmax.prop.2, fun R hR => ?_⟩
  by_contra! h
  have hRM : R ∉ M := fun hRM => by
    have := h R hRM
    rw [inter_self] at this
    exact hR this
  have hins : insert R M ∈ {𝒜 : Set (Set ℕ) | IsAD 𝒜 ∧ seed ⊆ 𝒜} := by
    refine ⟨⟨fun A hA => ?_, ?_⟩, hmax.prop.2.trans (subset_insert _ _)⟩
    · rcases hA with rfl | hA
      · exact hR
      · exact hmax.prop.1.1 A hA
    · refine pairwise_insert.2 ⟨hmax.prop.1.2, fun A hA _ => ⟨?_, ?_⟩⟩
      · exact h A hA
      · rw [inter_comm]
        exact h A hA
  exact hRM (hmax.2 hins (subset_insert _ _) (mem_insert R M))

/-- A fixed maximal almost disjoint family. -/
noncomputable def mad : Set (Set ℕ) := Classical.choose exists_mad

/-- The family `mad` is almost disjoint. -/
theorem mad_isAD : IsAD mad := (Classical.choose_spec exists_mad).1

/-- The family `mad` is infinite. -/
theorem mad_infinite : mad.Infinite :=
  seed_infinite.mono (Classical.choose_spec exists_mad).2.1

/-- The family `mad` is maximal. -/
theorem mad_max {R : Set ℕ} (hR : R.Infinite) : ∃ A ∈ mad, (R ∩ A).Infinite :=
  (Classical.choose_spec exists_mad).2.2 R hR

/-- Distinct members of `mad` meet in a finite set. -/
theorem finite_inter {A B : mad} (h : A ≠ B) : ((A : Set ℕ) ∩ B).Finite :=
  mad_isAD.2 A.property B.property fun e => h (Subtype.ext e)

/-! ### The space -/

/-- The carrier: naturals, one point for each member of `mad`, and an extra point. -/
inductive Pt : Type
  /-- A natural number. -/
  | nat : ℕ → Pt
  /-- The point attached to a member of `mad`. -/
  | blk : mad → Pt
  /-- The extra point. -/
  | top : Pt

/-- The members of `mad` whose point lies in `C`. -/
def blks (C : Set Pt) : Set mad := {A | Pt.blk A ∈ C}

/-- The naturals of `C` outside the members of `mad` whose point lies in `C`. -/
def rest (C : Set Pt) : Set ℕ := {n | Pt.nat n ∈ C ∧ ∀ A : mad, Pt.blk A ∈ C → n ∉ (A : Set ℕ)}

/-- The proper closed sets. -/
def Proper (C : Set Pt) : Prop :=
  (blks C).Finite ∧ (∀ A : mad, Pt.blk A ∈ C → ∀ n ∈ (A : Set ℕ), Pt.nat n ∈ C) ∧
    (rest C).Finite

/-- A proper closed set meets a member of `mad` whose point it misses in a finite set. -/
theorem Proper.trace {C : Set Pt} (hC : Proper C) {A : mad} (hA : Pt.blk A ∉ C) :
    {n | n ∈ (A : Set ℕ) ∧ Pt.nat n ∈ C}.Finite := by
  refine ((hC.1.biUnion fun B _ => (finite_inter (A := A) (B := B) ?_)).union hC.2.2).subset ?_
  · intro e
    subst e
    exact hA ‹_›
  · rintro n ⟨hnA, hnC⟩
    by_cases h : ∀ B : mad, Pt.blk B ∈ C → n ∉ (B : Set ℕ)
    · exact Or.inr ⟨hnC, h⟩
    · push Not at h
      obtain ⟨B, hB, hnB⟩ := h
      exact Or.inl (mem_biUnion (x := B) hB ⟨hnA, hnB⟩)

/-- The closed sets. -/
def IsClosedPt (C : Set Pt) : Prop := C = univ ∨ Proper C

/-- The topology on `Pt`. -/
instance : TopologicalSpace Pt :=
  TopologicalSpace.ofClosed {C | IsClosedPt C}
    (Or.inr ⟨by simp [blks], fun _ h => h.elim, by simp [rest]⟩)
    (fun 𝒞 h𝒞 => by
      by_cases hall : ∀ C ∈ 𝒞, C = univ
      · exact Or.inl (sInter_eq_univ.2 hall)
      push Not at hall
      obtain ⟨C₀, hC₀, hC₀u⟩ := hall
      have hP₀ : Proper C₀ := (h𝒞 hC₀).resolve_left hC₀u
      have hsub : ⋂₀ 𝒞 ⊆ C₀ := sInter_subset_of_mem hC₀
      have key : ∀ A : mad, Pt.blk A ∉ ⋂₀ 𝒞 →
          {n | n ∈ (A : Set ℕ) ∧ Pt.nat n ∈ ⋂₀ 𝒞}.Finite := by
        intro A hA
        simp only [mem_sInter, not_forall] at hA
        obtain ⟨C, hC, hAC⟩ := hA
        have hCu : C ≠ univ := fun e => hAC (e ▸ mem_univ _)
        exact ((h𝒞 hC).resolve_left hCu).trace hAC |>.subset
          fun n hn => ⟨hn.1, hn.2 C hC⟩
      refine Or.inr ⟨hP₀.1.subset fun A hA => hsub hA, fun A hA n hn => ?_, ?_⟩
      · refine mem_sInter.2 fun C hC => ?_
        rcases h𝒞 hC with rfl | hP
        · exact mem_univ _
        · exact hP.2.1 A (mem_sInter.1 hA C hC) n hn
      · have hfin : {A : mad | Pt.blk A ∈ C₀ ∧ Pt.blk A ∉ ⋂₀ 𝒞}.Finite :=
          hP₀.1.subset fun A hA => hA.1
        refine (hP₀.2.2.union (hfin.biUnion fun A hA => key A hA.2)).subset ?_
        rintro n ⟨hnS, hn⟩
        by_cases h : ∀ A : mad, Pt.blk A ∈ C₀ → n ∉ (A : Set ℕ)
        · exact Or.inl ⟨hsub hnS, h⟩
        · push Not at h
          obtain ⟨A, hA, hnA⟩ := h
          exact Or.inr (mem_biUnion (x := A) ⟨hA, fun hAS => hn A hAS hnA⟩ ⟨hnA, hnS⟩))
    (fun C hC D hD => by
      rcases hC with rfl | hC
      · exact Or.inl (univ_union _)
      rcases hD with rfl | hD
      · exact Or.inl (union_univ _)
      refine Or.inr ⟨(hC.1.union hD.1).subset fun A hA => hA, fun A hA n hn => ?_, ?_⟩
      · rcases hA with hA | hA
        · exact Or.inl (hC.2.1 A hA n hn)
        · exact Or.inr (hD.2.1 A hA n hn)
      · refine (hC.2.2.union hD.2.2).subset ?_
        rintro n ⟨hn | hn, h⟩
        · exact Or.inl ⟨hn, fun A hA => h A (Or.inl hA)⟩
        · exact Or.inr ⟨hn, fun A hA => h A (Or.inr hA)⟩)

/-- Closed sets of `Pt`. -/
theorem isClosed_iff {C : Set Pt} : IsClosed C ↔ IsClosedPt C := by
  rw [← isOpen_compl_iff]
  change Cᶜᶜ ∈ {C | IsClosedPt C} ↔ _
  rw [compl_compl]
  rfl

/-- Convergence: a sequence converges to `y` if it eventually avoids each proper closed set
missing `y`. -/
theorem tendsto_of_proper {u : ℕ → Pt} {y : Pt}
    (h : ∀ C, Proper C → y ∉ C → ∀ᶠ n in atTop, u n ∉ C) : Tendsto u atTop (𝓝 y) := by
  refine tendsto_nhds.2 fun U hU hyU => ?_
  have hc : IsClosedPt Uᶜ := isClosed_iff.1 hU.isClosed_compl
  have hcu : Uᶜ ≠ univ := fun e => (e ▸ mem_univ y : y ∈ Uᶜ) hyU
  exact (h Uᶜ (hc.resolve_left hcu) (not_not.2 hyU)).mono fun n hn => not_not.1 hn

/-- A convergent sequence eventually avoids each closed set missing the limit. -/
theorem eventually_not_mem {u : ℕ → Pt} {y : Pt} (hu : Tendsto u atTop (𝓝 y)) {C : Set Pt}
    (hC : Proper C) (hy : y ∉ C) : ∀ᶠ n in atTop, u n ∉ C :=
  hu.eventually ((isClosed_iff.2 (Or.inr hC)).isOpen_compl.mem_nhds hy)

/-! ### Noetherian -/

/-- A measure of the size of a closed set. -/
noncomputable def size (C : Set Pt) : WithTop (ℕ ×ₗ ℕ) := by
  classical
  exact if C = univ then ⊤ else
    (toLex ((blks C).ncard, (rest C).ncard + ({Pt.top} ∩ C).ncard) : ℕ ×ₗ ℕ)

/-- The measure strictly decreases along strict inclusions of closed sets. -/
theorem size_lt {C D : Set Pt} (hC : IsClosedPt C) (hD : IsClosedPt D) (h : C ⊂ D) :
    size C < size D := by
  have hCu : C ≠ univ := fun e => h.2 (e ▸ subset_univ D)
  rcases hD with rfl | hD
  · simp [size, hCu]
  have hDu : D ≠ univ := by
    rintro rfl
    have hf : (univ : Set mad).Finite := by simpa [blks] using hD.1
    exact mad_infinite (Set.finite_coe_iff.1 (finite_univ_iff.1 hf))
  have hP : Proper C := hC.resolve_left hCu
  simp only [size, hCu, hDu, ite_false, WithTop.coe_lt_coe, Prod.Lex.toLex_lt_toLex]
  have hb : blks C ⊆ blks D := fun A hA => h.1 hA
  have htf : ({Pt.top} ∩ D).Finite := (finite_singleton _).subset inter_subset_left
  have ht : ({Pt.top} ∩ C).ncard ≤ ({Pt.top} ∩ D).ncard :=
    ncard_le_ncard (inter_subset_inter_right _ h.1) htf
  rcases (ncard_le_ncard hb hD.1).lt_or_eq with hlt | heq
  · exact Or.inl hlt
  · refine Or.inr ⟨heq, ?_⟩
    have hbe : blks C = blks D := eq_of_subset_of_ncard_le hb heq.ge hD.1
    have hr : rest C ⊆ rest D := fun n hn => ⟨h.1 hn.1, fun A hA => hn.2 A (by
      change A ∈ blks C
      rw [hbe]
      exact hA)⟩
    have hle := ncard_le_ncard hr hD.2.2
    obtain ⟨x, hxD, hxC⟩ := exists_of_ssubset h
    cases x with
    | nat n =>
      have hnr : n ∈ rest D \ rest C := by
        refine ⟨⟨hxD, fun A hA hnA => hxC (hP.2.1 A (by
          change A ∈ blks C
          rw [hbe]
          exact hA) n hnA)⟩, fun hn => hxC hn.1⟩
      have hlt := ncard_lt_ncard (ssubset_of_subset_of_ne hr fun e => hnr.2 (e ▸ hnr.1)) hD.2.2
      omega
    | blk A =>
      have hA : A ∈ blks C := by
        rw [hbe]
        exact hxD
      exact absurd hA hxC
    | top =>
      have hlt : ({Pt.top} ∩ C).ncard < ({Pt.top} ∩ D).ncard :=
        ncard_lt_ncard ⟨inter_subset_inter_right _ h.1, fun hsub =>
          hxC (hsub ⟨mem_singleton _, hxD⟩).2⟩ htf
      omega

/-- The space is Noetherian. -/
theorem noetherianSpace : NoetherianSpace Pt := by
  have hwf : WellFounded fun C D : Closeds Pt => C < D :=
    Subrelation.wf (r := InvImage (· < ·) fun C : Closeds Pt => size C)
      (fun {C D} (hCD : C < D) => size_lt (isClosed_iff.1 C.isClosed) (isClosed_iff.1 D.isClosed)
        (SetLike.coe_ssubset_coe.2 hCD))
      (InvImage.wf _ wellFounded_lt)
  have : WellFoundedLT (Closeds Pt) := hwf
  exact ((noetherianSpace_tfae Pt).out 1 2).2 this

/-! ### Sequential -/

/-- Points `b_A` for distinct `A` converge to every point. -/
theorem tendsto_blk_of_injective {f : ℕ → mad} (hf : Function.Injective f) (y : Pt) :
    Tendsto (fun n => Pt.blk (f n)) atTop (𝓝 y) := by
  refine tendsto_of_proper fun C hC _ => ?_
  rw [← Nat.cofinite_eq_atTop]
  exact (hC.1.preimage hf.injOn).eventually_cofinite_notMem

/-- The constant sequence `b_A` converges to every point of `A`. -/
theorem tendsto_blk_nat {A : mad} {n : ℕ} (hn : n ∈ (A : Set ℕ)) :
    Tendsto (fun _ : ℕ => Pt.blk A) atTop (𝓝 (Pt.nat n)) :=
  tendsto_of_proper fun _ hC hnC => Eventually.of_forall fun _ hA => hnC (hC.2.1 A hA n hn)

/-- Distinct naturals of `A` converge to `b_A`. -/
theorem tendsto_nat_blk {A : mad} {g : ℕ → ℕ} (hg : Function.Injective g)
    (hgA : ∀ k, g k ∈ (A : Set ℕ)) : Tendsto (fun k => Pt.nat (g k)) atTop (𝓝 (Pt.blk A)) := by
  refine tendsto_of_proper fun C hC hAC => ?_
  rw [← Nat.cofinite_eq_atTop]
  refine ((hC.trace hAC).preimage hg.injOn).eventually_cofinite_notMem.mono fun k hk hkC => ?_
  exact hk ⟨hgA k, hkC⟩

/-- The space is sequential. -/
theorem sequentialSpace : SequentialSpace Pt := by
  refine ⟨fun S hS => isClosed_iff.2 ?_⟩
  by_cases hb : (blks S).Finite
  swap
  · refine Or.inl (eq_univ_of_forall fun y => ?_)
    let e := Set.Infinite.natEmbedding _ hb
    exact hS (fun k => (e k).property)
      (tendsto_blk_of_injective (f := fun k => (e k).val)
        (fun a b h => e.injective (Subtype.ext h)) y)
  refine Or.inr ⟨hb, fun A hA n hn => hS (fun _ => hA) (tendsto_blk_nat hn), ?_⟩
  by_contra hr
  obtain ⟨A, hAm, hA⟩ := mad_max hr
  let e := Set.Infinite.natEmbedding _ hA
  have hAS : Pt.blk ⟨A, hAm⟩ ∈ S :=
    hS (fun k => (e k).property.1.1)
      (tendsto_nat_blk (A := ⟨A, hAm⟩) (g := fun k => (e k).val)
        (fun a b h => e.injective (Subtype.ext h)) fun k => (e k).property.2)
  exact (e 0).property.1.2 ⟨A, hAm⟩ hAS (e 0).property.2

/-! ### Not Fréchet–Urysohn -/

/-- The extra point lies in the closure of the naturals. -/
theorem top_mem_closure : Pt.top ∈ closure (range Pt.nat) := by
  rcases isClosed_iff.1 (isClosed_closure (s := range Pt.nat)) with h | hP
  · rw [h]
    exact mem_univ _
  have : Infinite mad := mad_infinite.to_subtype
  obtain ⟨A, hA⟩ := hP.1.exists_notMem
  refine absurd ((hP.trace hA).subset fun n hn => ⟨hn, subset_closure ⟨n, rfl⟩⟩) ?_
  exact mad_isAD.1 A A.property

/-- No sequence of naturals converges to the extra point. -/
theorem not_tendsto_top (g : ℕ → ℕ) : ¬Tendsto (fun n => Pt.nat (g n)) atTop (𝓝 Pt.top) := by
  intro hg
  by_cases hR : (range g).Finite
  · have hP : Proper (Pt.nat '' range g) :=
      ⟨by simp [blks], fun _ h => by simp at h, hR.subset fun n hn => by
        obtain ⟨m, hm, hmn⟩ := hn.1
        cases hmn
        exact hm⟩
    obtain ⟨N, hN⟩ := (eventually_not_mem hg hP (by simp)).exists
    exact hN ⟨g N, mem_range_self N, rfl⟩
  obtain ⟨A, hAm, hA⟩ := mad_max hR
  have hP : Proper ({Pt.blk ⟨A, hAm⟩} ∪ Pt.nat '' A) := by
    refine ⟨(finite_singleton (⟨A, hAm⟩ : mad)).subset fun B hB => ?_, fun B hB n hn => ?_, ?_⟩
    · simpa [blks] using hB
    · have : B = ⟨A, hAm⟩ := by simpa using hB
      subst this
      exact Or.inr ⟨n, hn, rfl⟩
    · refine finite_empty.subset fun n hn => ?_
      have hnA : n ∈ A := by simpa using hn.1
      exact hn.2 ⟨A, hAm⟩ (Or.inl rfl) hnA
  obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_not_mem hg hP (by simp))
  refine hA ((finite_Iio N).image g |>.subset ?_)
  rintro _ ⟨⟨k, rfl⟩, hk⟩
  refine ⟨k, ?_, rfl⟩
  by_contra hkN
  exact hN k (not_lt.1 hkN) (Or.inr ⟨g k, hk, rfl⟩)

/-- The space is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace Pt := by
  intro _
  obtain ⟨x, hx, hxt⟩ := mem_closure_iff_seq_limit.1 top_mem_closure
  choose g hg using hx
  have : x = fun n => Pt.nat (g n) := funext fun n => (hg n).symm
  subst this
  exact not_tendsto_top g hxt

end TopologyByExample.MadSequentialNoetherian
