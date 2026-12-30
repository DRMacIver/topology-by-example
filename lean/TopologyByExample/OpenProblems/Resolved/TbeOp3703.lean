/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Theorems.PfaCompactness.Main
import TopologyByExample.Theorems.SparseTwin003
import TopologyByExample.OpenProblems.Resolved.ThreadPFA
import TopologyByExample.Axioms.Independence.PFA
import TopologyByExample.Theorems.PfaCharacter.Transfer
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.PiCharacterTransfers
import TopologyByExample.Theorems.OrdinalCardinalities
import Mathlib.Data.Nat.Pairing

/-!
# Nyikos's countably compact space question under PFA

We prove the countably tight case of Eisworth's perfect preimage theorem
(*On perfect pre-images of ω₁*, Topology Appl. 125 (2002), 263–278) and apply
it to the compact Fréchet closures supplied by PFA in countably compact T₅ spaces.
We use promises as in Eisworth and Nyikos, with positivity tested by diagonal
limits. Restrictions to closed sets in the filter let countable π-bases supply
the dense-set moves. At the end of the game, choose a point of countable
character in the compact trace and fuse there.

Adapted from PerfectFilter, ThreadPoset, ThreadProper and ThreadPFA, written by
Claude Opus 5.6 (Anthropic's AI model) under the direction of Deklan Webster.
This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function TopologicalSpace Topology Order Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3703

open CompactHausdorff FreeTower PearlTopologyProceedings1 SetTheory

variable {X : Type} [TopologicalSpace X] {f : X → OmegaOne}

/-- Compact initial segments of countable tightness. -/
structure Layered (f : X → OmegaOne) : Prop where
  cont : Continuous f
  compact : ∀ α, IsCompact (f ⁻¹' Iic α)
  unbounded : ∀ α, ∃ x, α < f x
  tight : CountablyTightSpace X

/-- The values of the map on the set are unbounded. -/
def Unb (f : X → OmegaOne) (S : Set X) : Prop := ∀ α, ∃ x ∈ S, α < f x
/-- A sequence with increasing values has a cluster point, whose value is the supremum. -/
theorem Layered.exists_cluster (h : Layered f) {x : ℕ → X} (hx : StrictMono (f ∘ x)) :
    ∃ y, (∀ O, IsOpen O → y ∈ O → ∀ N, ∃ n ≥ N, x n ∈ O) ∧ (∀ n, f (x n) < f y) ∧
      ∀ β < f y, ∃ n, β < f (x n) := by
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range (f ∘ x))
  obtain ⟨y, -, hy⟩ := (h.compact β).exists_mapClusterPt (u := x) (f := atTop)
    (tendsto_principal.2 (.of_forall fun n ↦ hβ (mem_range_self n)))
  have h1 : ∀ O, IsOpen O → y ∈ O → ∀ N, ∃ n ≥ N, x n ∈ O := fun O hO hyO N ↦
    frequently_atTop.1 (mapClusterPt_iff_frequently.1 hy O (hO.mem_nhds hyO)) N
  refine ⟨y, h1, fun n ↦ ?_, fun β hβ ↦ ?_⟩
  · by_contra h2
    obtain ⟨m, hm, h3⟩ := h1 (f ⁻¹' Iio (f (x (n + 1)))) (isOpen_Iio.preimage h.cont)
      ((not_lt.1 h2).trans_lt (hx (Nat.lt_succ_self n))) (n + 1)
    exact absurd (hx.monotone hm) (not_le.2 h3)
  · obtain ⟨n, -, h2⟩ := h1 (f ⁻¹' Ioi β) (isOpen_Ioi.preimage h.cont) hβ 0
    exact ⟨n, h2⟩

omit [TopologicalSpace X] in
/-- A sequence with increasing values can be chosen in given unbounded sets. -/
theorem exists_climb {S : ℕ → X → Set X} (hS : ∀ n y, Unb f (S n y)) (h0 : Nonempty X)
    (α : OmegaOne) : ∃ x : ℕ → X, α < f (x 0) ∧ StrictMono (f ∘ x) ∧
      ∀ n, x (n + 1) ∈ S n (x n) := by
  obtain ⟨y⟩ := h0
  obtain ⟨x0, -, hx0⟩ := hS 0 y α
  choose g hg hg' using fun n y ↦ hS n y (f y)
  let x : ℕ → X := fun n ↦ Nat.rec x0 (fun n y ↦ g n y) n
  exact ⟨x, hx0, strictMono_nat_of_lt_succ fun n ↦ hg' n (x n), fun n ↦ hg n (x n)⟩

/-- A maximal filter of closed unbounded sets. -/
structure Big (f : X → OmegaOne) (F : Set (Set X)) : Prop where
  closed : ∀ A ∈ F, IsClosed A
  inter : ∀ A ∈ F, ∀ B ∈ F, A ∩ B ∈ F
  unb : ∀ A ∈ F, Unb f A
  univ : Set.univ ∈ F
  max : ∀ C, IsClosed C → (∀ A ∈ F, Unb f (C ∩ A)) → C ∈ F

theorem Layered.exists_big (h : Layered f) : ∃ F, Big f F := by
  let 𝒮 : Set (Set (Set X)) := {F | (∀ A ∈ F, IsClosed A) ∧ (∀ A ∈ F, ∀ B ∈ F, A ∩ B ∈ F) ∧
    (∀ A ∈ F, Unb f A) ∧ Set.univ ∈ F}
  have h0 : {Set.univ} ∈ 𝒮 := by
    refine ⟨fun A hA ↦ ?_, fun A hA B hB ↦ ?_, fun A hA α ↦ ?_, rfl⟩
    · rw [mem_singleton_iff.1 hA]
      exact isClosed_univ
    · rw [mem_singleton_iff.1 hA, mem_singleton_iff.1 hB, inter_self]
      rfl
    · rw [mem_singleton_iff.1 hA]
      obtain ⟨x, hx⟩ := h.unbounded α
      exact ⟨x, mem_univ x, hx⟩
  obtain ⟨F, -, hF⟩ := zorn_subset_nonempty 𝒮 (fun c hc hch hne ↦ by
    refine ⟨⋃₀ c, ⟨?_, ?_, ?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · rintro A ⟨s, hs, hA⟩
      exact (hc hs).1 A hA
    · rintro A ⟨s, hs, hA⟩ B ⟨t, ht, hB⟩
      rcases hch.total hs ht with h1 | h1
      · exact ⟨t, ht, (hc ht).2.1 A (h1 hA) B hB⟩
      · exact ⟨s, hs, (hc hs).2.1 A hA B (h1 hB)⟩
    · rintro A ⟨s, hs, hA⟩
      exact (hc hs).2.2.1 A hA
    · obtain ⟨s, hs⟩ := hne
      exact ⟨s, hs, (hc hs).2.2.2⟩) _ h0
  obtain ⟨h1, h2, h3, h4⟩ := hF.prop
  refine ⟨F, h1, h2, h3, h4, fun C hC hCF ↦ ?_⟩
  have h5 : F ∪ (fun A ↦ C ∩ A) '' F ∈ 𝒮 := by
    refine ⟨?_, ?_, ?_, .inl h4⟩
    · rintro A (hA | ⟨A, hA, rfl⟩)
      · exact h1 A hA
      · exact hC.inter (h1 A hA)
    · rintro A (hA | ⟨A, hA, rfl⟩) B (hB | ⟨B, hB, rfl⟩)
      · exact .inl (h2 A hA B hB)
      · exact .inr ⟨A ∩ B, h2 A hA B hB, inter_left_comm C A B⟩
      · exact .inr ⟨A ∩ B, h2 A hA B hB, (inter_assoc C A B).symm⟩
      · exact .inr ⟨A ∩ B, h2 A hA B hB, inter_inter_distrib_left C A B⟩
    · rintro A (hA | ⟨A, hA, rfl⟩)
      · exact h3 A hA
      · exact hCF A hA
  exact hF.le_of_ge h5 subset_union_left (.inr ⟨_, h4, inter_univ C⟩)

variable {F : Set (Set X)}

theorem Layered.nonempty (h : Layered f) : Nonempty X :=
  let ⟨x, _⟩ := h.unbounded ⊥
  ⟨x⟩

theorem Big.tail (hF : Big f F) (h : Layered f) (α : OmegaOne) : f ⁻¹' Ici α ∈ F := by
  refine hF.max _ (isClosed_Ici.preimage h.cont) fun A hA β ↦ ?_
  obtain ⟨x, hx, h1⟩ := hF.unb A hA (α ⊔ β)
  exact ⟨x, ⟨(le_max_left α β).trans h1.le, hx⟩, (le_max_right α β).trans_lt h1⟩

theorem Big.iInter (hF : Big f F) (h : Layered f) {A : ℕ → Set X} (hA : ∀ n, A n ∈ F) :
    ⋂ n, A n ∈ F := by
  refine hF.max _ (isClosed_iInter fun n ↦ hF.closed _ (hA n)) fun G hG α ↦ ?_
  have h1 : ∀ n, (⋂ i ≤ n, A i) ∩ G ∈ F := by
    intro n
    induction n with
    | zero => simpa using hF.inter _ (hA 0) _ hG
    | succ n ih =>
      have h2 : (⋂ i ≤ n + 1, A i) ∩ G = A (n + 1) ∩ ((⋂ i ≤ n, A i) ∩ G) := by
        ext x
        simp only [mem_inter_iff, mem_iInter, Nat.le_succ_iff]
        constructor
        · exact fun hx ↦ ⟨hx.1 _ (.inr rfl), fun i hi ↦ hx.1 i (.inl hi), hx.2⟩
        · rintro ⟨h3, h4, h5⟩
          refine ⟨fun i hi ↦ ?_, h5⟩
          rcases hi with hi | rfl
          · exact h4 i hi
          · exact h3
      rw [h2]
      exact hF.inter _ (hA _) _ ih
  obtain ⟨x, hx0, hx, hx1⟩ := exists_climb (f := f) (S := fun n _ ↦ (⋂ i ≤ n, A i) ∩ G)
    (fun n _ ↦ hF.unb _ (h1 n)) h.nonempty α
  obtain ⟨y, hy, hy1, -⟩ := h.exists_cluster hx
  refine ⟨y, ⟨mem_iInter.2 fun i ↦ ?_, ?_⟩, hx0.trans (hy1 0)⟩
  · by_contra h2
    obtain ⟨n, hn, h3⟩ := hy _ (hF.closed _ (hA i)).isOpen_compl h2 (i + 1)
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    exact h3 (mem_iInter₂.1 (hx1 m).1 i (by omega))
  · by_contra h2
    obtain ⟨n, hn, h3⟩ := hy _ (hF.closed _ hG).isOpen_compl h2 1
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    exact h3 (hx1 m).2

theorem Big.sInter (hF : Big f F) (h : Layered f) {𝒜 : Set (Set X)} (hc : 𝒜.Countable)
    (hA : 𝒜 ⊆ F) : ⋂₀ 𝒜 ∈ F := by
  rcases 𝒜.eq_empty_or_nonempty with rfl | hne
  · rw [sInter_empty]
    exact hF.univ
  · obtain ⟨A, rfl⟩ := hc.exists_eq_range hne
    rw [sInter_range]
    exact hF.iInter h fun n ↦ hA (mem_range_self n)


/-- A test on the trace of a set of points. Lists of parameters allow
one test at each captured point to be imposed simultaneously. -/
def Test (F : Set (Set X)) (T : Set X) : Prop :=
  ∃ A : List X → Set X, (∀ l, A l ∈ F) ∧ ∀ C : Set X, ∀ x,
    (∀ l : List X, (∀ y ∈ l, y ∈ C) → x ∈ closure (C ∩ A l)) → x ∈ T

def Pos (F : Set (Set X)) (S : Set X) : Prop :=
  ∀ T, Test F T → (T ∩ S).Nonempty

theorem Pos.mono {S T : Set X} (h : Pos F S) (hs : S ⊆ T) : Pos F T :=
  fun A hA ↦ (h A hA).mono (inter_subset_inter_right A hs)

theorem test_inter (hF : Big f F) (h : Layered f) {I : Type} [Countable I]
    {T : I → Set X} (ht : ∀ i, Test F (T i)) : Test F (⋂ i, T i) := by
  choose A ha he using ht
  refine ⟨fun l ↦ ⋂₀ range (fun i ↦ A i l), fun l ↦ hF.sInter h (countable_range _)
      (range_subset_iff.mpr fun i ↦ ha i l), fun C x hx ↦ mem_iInter.mpr fun i ↦
        he i C x fun l hl ↦ closure_mono ?_ (hx l hl)⟩
  exact fun z hz ↦ ⟨hz.1, hz.2 _ (mem_range_self i)⟩

theorem Pos.exists_of_iUnion (hF : Big f F) (h : Layered f) {I : Type} [Countable I]
    {S : I → Set X} (hs : Pos F (⋃ i, S i)) : ∃ i, Pos F (S i) := by
  by_contra! hn
  simp only [Pos, not_forall] at hn
  choose T ht hm using hn
  obtain ⟨x, hx, hy⟩ := hs _ (test_inter hF h ht)
  obtain ⟨i, hi⟩ := mem_iUnion.mp hy
  exact hm i ⟨x, mem_iInter.mp hx i, hi⟩

theorem Big.positive (hF : Big f F) (h : Layered f) {G : Set X} (hg : G ∈ F) :
    Pos F G := by
  rintro T ⟨A, ha, ht⟩
  let next (s : Finset X) := G ∩
    ⋂₀ range (fun l : List s ↦ A (l.map Subtype.val))
  have hn (s : Finset X) (a : OmegaOne) : ∃ x ∈ next s, a < f x :=
    hF.unb _ (hF.inter _ hg _ (hF.sInter h (countable_range _)
      (range_subset_iff.mpr fun l ↦ ha _))) a
  choose g hg1 hg2 using hn
  classical
  let s : ℕ → Finset X × OmegaOne := fun n ↦ Nat.rec (∅, ⊥) (fun _ r ↦
    (insert (g r.1 r.2) r.1, f (g r.1 r.2))) n
  let y (n : ℕ) := g (s n).1 (s n).2
  have hm : Monotone fun n ↦ (s n).1 := monotone_nat_of_le_succ fun n ↦ Finset.subset_insert _ _
  have hi : StrictMono (f ∘ y) := strictMono_nat_of_lt_succ fun n ↦
    hg2 (s (n+1)).1 (s (n+1)).2
  obtain ⟨x, hx, -, -⟩ := h.exists_cluster hi
  refine ⟨x, ht (range y) x fun l hl ↦ ?_, ?_⟩
  · have hh : ∃ n, ∀ z ∈ l, z ∈ (s n).1 := by
      induction l with
      | nil => exact ⟨0, by simp⟩
      | cons z l ih =>
        obtain ⟨i, rfl⟩ := hl z (List.mem_cons_self ..)
        obtain ⟨j, hj⟩ := ih fun w hw ↦ hl w (List.mem_cons_of_mem _ hw)
        refine ⟨(i+1) ⊔ j, fun w hw ↦ ?_⟩
        rcases List.mem_cons.mp hw with rfl | hw
        · exact hm le_sup_left (Finset.mem_insert_self _ _)
        exact hm le_sup_right (hj w hw)
    obtain ⟨n, hn⟩ := hh
    refine mem_closure_iff.mpr fun V hv hxv ↦ ?_
    obtain ⟨k, hk, hk'⟩ := hx V hv hxv n
    have hsub : ∀ z ∈ l, z ∈ (s k).1 := fun z hz ↦ hm hk (hn z hz)
    refine ⟨y k, hk', mem_range_self k, (hg1 (s k).1 (s k).2).2 _ ⟨l.attachWith _ hsub, ?_⟩⟩
    simp
  · by_contra he
    obtain ⟨k, _, hk⟩ := hx _ (hF.closed _ hg).isOpen_compl he 0
    exact hk (hg1 (s k).1 (s k).2).1

theorem Big.closed_mem (hF : Big f F) (h : Layered f) {T : Set X}
    (hc : IsClosed T) (ht : Test F T) : T ∈ F := by
  refine hF.max _ hc fun A ha α ↦ ?_
  obtain ⟨x, hx, h1, h2⟩ := hF.positive h (hF.inter _ ha _ (hF.tail h (succ α))) T ht
  exact ⟨x, ⟨hx, h1⟩, (lt_succ α).trans_le h2⟩

theorem Pos.exists_good {D : Set X} (hd : Pos F D) (hF : Big f F) (h : Layered f)
    {v : X → Set X} (hv : ∀ x ∈ D, IsOpen (v x) ∧ x ∈ v x) :
    ∃ A ∈ F, ∀ z ∈ A, Pos F {x ∈ D | z ∈ v x} := by
  let S := {z | ¬ Pos F {x ∈ D | z ∈ v x}}
  have hc : IsClosed S := by
    rw [← closure_subset_iff_isClosed]
    intro x hx
    have := h.tight
    obtain ⟨B, hB, hb, hxB⟩ := CountablyTightSpace.out S x hx
    have : Countable B := hb.to_subtype
    intro hpos
    have hh : Pos F (⋃ y : B, {z ∈ D | y.val ∈ v z}) := by
      refine hpos.mono fun z hz ↦ ?_
      obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hxB _ (hv z hz.1).1 hz.2
      exact mem_iUnion.mpr ⟨⟨y, hy'⟩, hz.1, hy⟩
    obtain ⟨y, hy⟩ := hh.exists_of_iUnion hF h
    exact hB y.property hy
  have hs : S ∉ F := by
    intro hs
    have ht (y : X) : ∃ A : List X → Set X, (∀ l, A l ∈ F) ∧ (y ∈ S →
        ∀ C : Set X, ∀ x, (∀ l : List X, (∀ z ∈ l, z ∈ C) → x ∈ closure (C ∩ A l)) →
          x ∈ D → y ∉ v x) := by
      by_cases hy : y ∈ S
      · obtain ⟨T, ht⟩ := not_forall.mp hy
        obtain ⟨⟨A, ha, he⟩, hm⟩ := not_imp.mp ht
        exact ⟨A, ha, fun _ C x hx hxd hyx ↦ hm ⟨x, he C x hx, hxd, hyx⟩⟩
      exact ⟨fun _ ↦ univ, fun _ ↦ hF.univ, fun he ↦ (hy he).elim⟩
    choose A ha he using ht
    let R : List X → Set X
      | [] => S
      | y :: l => A y l
    have hr : ∀ l, R l ∈ F
      | [] => hs
      | y :: l => ha y l
    let T := {x | ∃ C : Set X, ∀ l : List X, (∀ z ∈ l, z ∈ C) → x ∈ closure (C ∩ R l)}
    obtain ⟨x, ⟨C, hx⟩, hxd⟩ := hd T ⟨R, hr, fun C x hx ↦ ⟨C, hx⟩⟩
    obtain ⟨y, hy, hyc, hys⟩ := mem_closure_iff.mp (hx [] (by simp)) _ (hv x hxd).1 (hv x hxd).2
    exact he y hys C x
      (fun l hl ↦ hx (y :: l)
        (by simpa only [List.mem_cons, forall_eq_or_imp] using And.intro hyc hl)) hxd hy
  by_contra! hn
  apply hs
  refine hF.max S hc fun G hg α ↦ ?_
  obtain ⟨z, ⟨hz, hz'⟩, hbad⟩ := hn _ (hF.inter _ hg _ (hF.tail h (succ α)))
  exact ⟨z, ⟨hbad, hz⟩, (lt_succ α).trans_le hz'⟩

/-- A set of points together with neighbourhoods of its points. -/
abbrev Promise (X : Type) : Type := Set X × (X → Set X)

/-- The points whose neighbourhoods contain the given set. -/
def cut (φ : Promise X) (N : Set X) : Promise X := ({x ∈ φ.1 | N ⊆ φ.2 x}, φ.2)

omit [TopologicalSpace X] in
theorem cut_empty (φ : Promise X) : cut φ ∅ = φ :=
  Prod.ext (Set.ext fun _ ↦ ⟨fun h ↦ h.1, fun h ↦ ⟨h, empty_subset _⟩⟩) rfl

omit [TopologicalSpace X] in
theorem cut_cut (φ : Promise X) (N N' : Set X) : cut (cut φ N) N' = cut φ (N ∪ N') :=
  Prod.ext (Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1.1, union_subset h.1.2 h.2⟩,
    fun h ↦ ⟨⟨h.1, subset_union_left.trans h.2⟩, subset_union_right.trans h.2⟩⟩) rfl

def IsPromise (F : Set (Set X)) (φ : Promise X) : Prop :=
  Pos F φ.1 ∧ ∃ B ∈ F, ∀ y ∈ φ.1, ∃ U, IsOpen U ∧ y ∈ U ∧ B ∩ U ⊆ φ.2 y

theorem good {φ : Promise X} (hF : Big f F) (h : Layered f) (hp : IsPromise F φ) :
    ∃ G ∈ F, ∀ z ∈ G, Pos F {y ∈ φ.1 | ∃ U, IsOpen U ∧ z ∈ U ∧ G ∩ U ⊆ φ.2 y} := by
  obtain ⟨hd, B, hb, hv⟩ := hp
  choose! v ho he hs using hv
  obtain ⟨A, ha, hw⟩ := hd.exists_good hF h (v := v) (fun y hy ↦ ⟨ho y hy, he y hy⟩)
  exact ⟨A ∩ B, hF.inter _ ha _ hb, fun z hz ↦ (hw z hz.1).mono fun y hy ↦
    ⟨hy.1, v y, ho y hy.1, hy.2, fun _ hw ↦ hs y hy.1 ⟨hw.1.2, hw.2⟩⟩⟩

/-- A bounded closed set on which the map is injective, with countably many promises. -/
structure Cond (f : X → OmegaOne) (F : Set (Set X)) where
  /-- The closed set. -/
  K : Set X
  /-- The promises. -/
  P : Set (Promise X)
  closed : IsClosed K
  bdd : ∃ α, ∀ x ∈ K, f x ≤ α
  inj : InjOn f K
  countable : P.Countable
  prom : ∀ φ ∈ P, IsPromise F φ

omit [TopologicalSpace X] in
theorem diff_union {A B C : Set X} (h : A ⊆ B) (h' : B ⊆ C) : B \ A ∪ C \ B = C \ A := by
  ext x
  constructor
  · rintro (h1 | h1)
    · exact ⟨h' h1.1, h1.2⟩
    · exact ⟨h1.1, fun h2 ↦ h1.2 (h h2)⟩
  · intro h1
    by_cases h2 : x ∈ B
    · exact .inl ⟨h2, h1.2⟩
    · exact .inr ⟨h1.1, h2⟩

/-- A stronger condition has more points, which have larger values, and it keeps the promises. -/
instance : Preorder (Cond f F) where
  le p q := p.K ⊆ q.K ∧ (∀ x ∈ q.K \ p.K, ∀ y ∈ p.K, f y < f x) ∧
    ∀ φ ∈ p.P, cut φ (q.K \ p.K) ∈ q.P
  le_refl p := ⟨subset_rfl, fun x hx ↦ (hx.2 hx.1).elim, fun φ hφ ↦ by
    rwa [Set.sdiff_self, cut_empty]⟩
  le_trans p q r h h' := by
    refine ⟨h.1.trans h'.1, fun x hx y hy ↦ ?_, fun φ hφ ↦ ?_⟩
    · by_cases hxq : x ∈ q.K
      · exact h.2.1 x ⟨hxq, hx.2⟩ y hy
      · exact h'.2.1 x ⟨hx.1, hxq⟩ y (h.1 hy)
    · have h1 := h'.2.2 _ (h.2.2 φ hφ)
      rwa [cut_cut, diff_union h.1 h'.1] at h1

instance : Nonempty (Cond f F) :=
  ⟨⟨∅, ∅, isClosed_empty, ⟨⊥, fun _ h ↦ h.elim⟩, injOn_empty f, countable_empty,
    fun _ h ↦ h.elim⟩⟩

theorem IsPromise.cut {φ : Promise X} (h : IsPromise F φ) {N : Set X}
    (hN : Pos F {x ∈ φ.1 | N ⊆ φ.2 x}) : IsPromise F (cut φ N) :=
  ⟨hN, let ⟨B, hb, hv⟩ := h.2; ⟨B, hb, fun x hx ↦ hv x hx.1⟩⟩

/-- A condition can be extended by a point with a large value. -/
theorem Cond.exists_ge [T1Space X] (hF : Big f F) (h : Layered f) (p : Cond f F) (α : OmegaOne) :
    ∃ q, p ≤ q ∧ ∃ x ∈ q.K, α < f x := by
  have h1 : ∀ φ : Promise X, ∃ A ∈ F, φ ∈ p.P → ∀ z ∈ A, Pos F {x ∈ φ.1 | z ∈ φ.2 x} := by
    intro φ
    by_cases hφ : φ ∈ p.P
    · obtain ⟨A, hA, h2⟩ := good hF h (p.prom φ hφ)
      refine ⟨A, hA, fun _ z hz ↦ (h2 z hz).mono ?_⟩
      rintro y ⟨hy, U, _, hu, he⟩
      exact ⟨hy, he ⟨hz, hu⟩⟩
    · exact ⟨_, hF.univ, fun h ↦ (hφ h).elim⟩
  choose A hA hA' using h1
  obtain ⟨β, hβ⟩ := p.bdd
  obtain ⟨z, hz, hzα⟩ := hF.unb _ (hF.sInter h (p.countable.image A) (by
    rintro _ ⟨φ, -, rfl⟩
    exact hA φ)) (α ⊔ β)
  have h2 : ∀ y ∈ p.K, f y < f z := fun y hy ↦ ((hβ y hy).trans le_sup_right).trans_lt hzα
  have h3 : z ∉ p.K := fun h ↦ lt_irrefl _ (h2 z h)
  have h4 : insert z p.K \ p.K = {z} := by
    ext y
    constructor
    · rintro ⟨rfl | hy, hy'⟩
      · rfl
      · exact (hy' hy).elim
    · rintro rfl
      exact ⟨mem_insert _ _, h3⟩
  refine ⟨⟨insert z p.K, (fun φ ↦ cut φ {z}) '' p.P, ?_, ⟨f z, ?_⟩, ?_, p.countable.image _, ?_⟩,
    ⟨subset_insert _ _, ?_, ?_⟩, z, mem_insert _ _, le_sup_left.trans_lt hzα⟩
  · exact isClosed_singleton.union p.closed
  · rintro y (rfl | hy)
    · exact le_rfl
    · exact (h2 y hy).le
  · refine (injOn_insert h3).2 ⟨p.inj, ?_⟩
    rintro ⟨y, hy, h5⟩
    exact (h2 y hy).ne h5
  · rintro _ ⟨φ, hφ, rfl⟩
    refine (p.prom φ hφ).cut ((hA' φ hφ z (hz _ ⟨φ, hφ, rfl⟩)).mono fun x hx ↦ ?_)
    exact ⟨hx.1, singleton_subset_iff.2 hx.2⟩
  · intro x hx y hy
    obtain rfl : x = z := h4.subset hx
    exact h2 y hy
  · intro φ hφ
    change cut φ (insert z p.K \ p.K) ∈ _
    rw [h4]
    exact ⟨φ, hφ, rfl⟩

/-- For most points `z` there are extensions in the dense set with new points only near `z`. -/
theorem Cond.exists_near (hF : Big f F) (h : Layered f) (p : Cond f F) {D : Set (Cond f F)}
    (hD : IsCofinal D) {B : Set X} (hb : B ∈ F) :
    ∃ A ∈ F, ∀ z ∈ A, ∀ V, IsOpen V → z ∈ V → ∃ q ∈ D, p ≤ q ∧ q.K \ p.K ⊆ B ∩ V := by
  let S : Set X := {z | ∃ V, IsOpen V ∧ z ∈ V ∧ ¬ ∃ q ∈ D, p ≤ q ∧ q.K \ p.K ⊆ B ∩ V}
  by_cases hS : Pos F S
  · exfalso
    have h1 : ∀ z, ∃ V, z ∈ S → IsOpen V ∧ z ∈ V ∧ ¬ ∃ q ∈ D, p ≤ q ∧ q.K \ p.K ⊆ B ∩ V := by
      intro z
      by_cases hz : z ∈ S
      · obtain ⟨V, hV⟩ := hz
        exact ⟨V, fun _ ↦ hV⟩
      · exact ⟨∅, fun h ↦ (hz h).elim⟩
    choose v hv using h1
    let p' : Cond f F := ⟨p.K, insert (S, fun x ↦ B ∩ v x) p.P, p.closed, p.bdd, p.inj,
        p.countable.insert _, by
      rintro φ (rfl | hφ)
      · exact ⟨hS, B, hb, fun x hx ↦ ⟨v x, (hv x hx).1, (hv x hx).2.1, subset_rfl⟩⟩
      · exact p.prom φ hφ⟩
    have hp : p ≤ p' := ⟨subset_rfl, fun x hx ↦ (hx.2 hx.1).elim, fun φ hφ ↦ by
      change cut φ (p.K \ p.K) ∈ insert (S, fun x ↦ B ∩ v x) p.P
      rw [Set.sdiff_self, cut_empty]
      exact .inr hφ⟩
    obtain ⟨q, hq, hpq⟩ := hD p'
    have h2 := (q.prom _ (hpq.2.2 _ (mem_insert _ _))).1
    obtain ⟨z, -, hz, hz'⟩ := h2 univ ⟨fun _ ↦ univ, fun _ ↦ hF.univ, fun _ _ _ ↦ trivial⟩
    exact (hv z hz).2.2 ⟨q, hq, hp.trans hpq, hz'⟩
  · obtain ⟨T, ht⟩ := not_forall.mp hS
    obtain ⟨ht, hn⟩ := not_imp.mp ht
    have hc : IsOpen S := by
      rw [isOpen_iff_mem_nhds]
      rintro z ⟨V, hv, hz, he⟩
      exact mem_of_superset (hv.mem_nhds hz) fun y hy ↦ ⟨V, hv, hy, he⟩
    obtain ⟨A, ha, he⟩ := ht
    have hs := hF.closed_mem h hc.isClosed_compl ⟨A, ha, fun C x hx hx' ↦ hn ⟨x, he C x hx, hx'⟩⟩
    exact ⟨_, hs, fun z hz V hv hzv ↦ of_not_not fun hn ↦ hz ⟨V, hv, hzv, hn⟩⟩

/-- An increasing sequence of conditions whose new points converge has an upper bound, if the
promises are kept in the limit. -/
theorem Cond.exists_limit [T2Space X] {p : ℕ → Cond f F} (hp : Monotone p) {x : X}
    (h1 : ∀ n, ∀ y ∈ (p n).K, f y < f x)
    (h2 : ∀ O, IsOpen O → x ∈ O → ∃ m, ∀ j ≥ m, (p j).K \ (p m).K ⊆ O)
    (h3 : ∀ n, ∀ φ ∈ (p n).P, ∃ m ≥ n, ∃ O, x ∈ O ∧ (∀ j ≥ m, (p j).K \ (p m).K ⊆ O) ∧
      Pos F {y ∈ φ.1 | (p m).K \ (p n).K ⊆ φ.2 y ∧ O ⊆ φ.2 y}) : ∃ q, ∀ n, p n ≤ q := by
  let K : Set X := insert x (⋃ n, (p n).K)
  have hK : IsClosed K := by
    refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun y hy ↦ ?_)
    have hyx : y ≠ x := fun h ↦ hy (.inl h)
    obtain ⟨U, V, hU, hV, hyU, hxV, hUV⟩ := t2_separation hyx
    obtain ⟨m, hm⟩ := h2 V hV hxV
    have hym : y ∉ (p m).K := fun h ↦ hy (.inr (mem_iUnion.2 ⟨m, h⟩))
    filter_upwards [hU.mem_nhds hyU, (p m).closed.isOpen_compl.mem_nhds hym] with z hz hz'
    rintro (rfl | hzK)
    · exact disjoint_left.1 hUV hz hxV
    · obtain ⟨n, hn⟩ := mem_iUnion.1 hzK
      refine disjoint_left.1 hUV hz (hm (n ⊔ m) le_sup_right ⟨?_, hz'⟩)
      exact (hp le_sup_left).1 hn
  have hinj : InjOn f K := by
    have h4 : ∀ y ∈ ⋃ n, (p n).K, f y < f x := fun y hy ↦
      let ⟨n, hn⟩ := mem_iUnion.1 hy
      h1 n y hn
    refine (injOn_insert fun h ↦ lt_irrefl _ (h4 x h)).2 ⟨?_, ?_⟩
    · intro y hy z hz hyz
      obtain ⟨n, hn⟩ := mem_iUnion.1 hy
      obtain ⟨m, hm⟩ := mem_iUnion.1 hz
      exact (p (n ⊔ m)).inj ((hp le_sup_left).1 hn) ((hp le_sup_right).1 hm) hyz
    · rintro ⟨y, hy, h5⟩
      exact (h4 y hy).ne h5
  refine ⟨⟨K, ⋃ n, (fun φ ↦ cut φ (K \ (p n).K)) '' (p n).P, hK, ⟨f x, ?_⟩, hinj,
    countable_iUnion fun n ↦ (p n).countable.image _, ?_⟩, fun n ↦ ⟨?_, ?_, fun φ hφ ↦ ?_⟩⟩
  · rintro y (rfl | hy)
    · exact le_rfl
    · obtain ⟨n, hn⟩ := mem_iUnion.1 hy
      exact (h1 n y hn).le
  · intro ψ hψ
    obtain ⟨n, φ, hφ, rfl⟩ := mem_iUnion.1 hψ
    obtain ⟨m, hmn, O, hxO, hO, h4⟩ := h3 n φ hφ
    refine ((p n).prom φ hφ).cut (h4.mono fun y hy ↦ ⟨hy.1, ?_⟩)
    rintro z ⟨rfl | hz, hzn⟩
    · exact hy.2.2 hxO
    · obtain ⟨j, hj⟩ := mem_iUnion.1 hz
      by_cases hzm : z ∈ (p m).K
      · exact hy.2.1 ⟨hzm, hzn⟩
      · exact hy.2.2 (hO (j ⊔ m) le_sup_right ⟨(hp le_sup_left).1 hj, hzm⟩)
  · exact fun y hy ↦ .inr (mem_iUnion.2 ⟨n, hy⟩)
  · rintro y ⟨rfl | hy, hyn⟩ z hz
    · exact h1 n z hz
    · obtain ⟨j, hj⟩ := mem_iUnion.1 hy
      exact (hp (le_sup_left : n ≤ n ⊔ j)).2.1 y ⟨(hp le_sup_right).1 hj, hyn⟩ z hz
  · exact mem_iUnion.2 ⟨n, φ, hφ, rfl⟩

/-- A sequence of conditions in a countable set which meets given dense sets and has an upper
bound. -/
theorem exists_fusion [T2Space X] {R : Set (Cond f F)} (hR : R.Countable) (hF : Big f F)
    (h : Layered f) {D : ℕ → Set (Cond f F)} {x : X} (h1 : ∀ p ∈ R, ∀ y ∈ p.K, f y < f x)
    {V : ℕ → Set X} (hV : Antitone V) (hV1 : ∀ n, x ∈ V n)
    (hV2 : ∀ O, IsOpen O → x ∈ O → ∃ n, V n ⊆ O)
    (h2 : ∀ p ∈ R, ∀ φ ∈ p.P, Pos F {y ∈ φ.1 | ∃ n, V n ⊆ φ.2 y})
    (h3 : ∀ p ∈ R, ∀ m k, ∃ q ∈ R, q ∈ D m ∧ p ≤ q ∧ q.K \ p.K ⊆ V k)
    {p₀ : Cond f F} (hp₀ : p₀ ∈ R) :
    ∃ q, p₀ ≤ q ∧ ∀ n, ∃ p ∈ R, p ∈ D n ∧ p ≤ q := by
  obtain ⟨g, hg⟩ : ∃ g : ℕ → Cond f F × Promise X, ∀ p ∈ R, ∀ φ ∈ p.P, ∃ i, g i = (p, φ) := by
    have h4 : (⋃ p ∈ R, (fun φ ↦ (p, φ)) '' p.P).Countable :=
      hR.biUnion fun p _ ↦ p.countable.image _
    have : Nonempty (Cond f F × Promise X) := ⟨(p₀, (∅, fun _ ↦ ∅))⟩
    obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.1 h4
    exact ⟨g, fun p hp φ hφ ↦ hg (mem_iUnion₂.2 ⟨p, hp, φ, hφ, rfl⟩)⟩
  -- one step of the construction
  have step : ∀ (m : ℕ) (s : {s : Cond f F × ℕ // s.1 ∈ R}), ∃ t : {t : Cond f F × ℕ // t.1 ∈ R},
      s.val.1 ≤ t.val.1 ∧ t.val.1 ∈ D m ∧ s.val.2 ≤ t.val.2 ∧ m ≤ t.val.2 ∧
      t.val.1.K \ s.val.1.K ⊆ V t.val.2 ∧ ∀ r φ, g m.unpair.1 = (r, φ) → φ ∈ r.P → r ≤ s.val.1 →
        Pos F {y ∈ φ.1 | s.val.1.K \ r.K ⊆ φ.2 y ∧ V t.val.2 ⊆ φ.2 y} := by
    rintro m ⟨⟨p, k⟩, hp⟩
    obtain ⟨j, hj⟩ : ∃ j, ∀ r φ, g m.unpair.1 = (r, φ) → φ ∈ r.P → r ≤ p →
        Pos F {y ∈ φ.1 | p.K \ r.K ⊆ φ.2 y ∧ V j ⊆ φ.2 y} := by
      rcases g m.unpair.1 with ⟨r, φ⟩
      by_cases h4 : φ ∈ r.P ∧ r ≤ p
      · obtain ⟨hφ, hrp⟩ := h4
        have h5 := h2 p hp _ (hrp.2.2 φ hφ)
        have h6 := (h5.mono (T := ⋃ j, {y ∈ φ.1 | p.K \ r.K ⊆ φ.2 y ∧ V j ⊆ φ.2 y})
          fun y hy ↦ by
            obtain ⟨j, hj⟩ := hy.2
            exact mem_iUnion.2 ⟨j, hy.1.1, hy.1.2, hj⟩).exists_of_iUnion hF h
        obtain ⟨j, hj⟩ := h6
        refine ⟨j, fun r' φ' h7 _ _ ↦ ?_⟩
        cases h7
        exact hj
      · exact ⟨0, fun r' φ' h5 h6 h7 ↦ (h4 (by cases h5; exact ⟨h6, h7⟩)).elim⟩
    let k' := k ⊔ (m ⊔ j)
    obtain ⟨q, hq, hqD, hpq, hqV⟩ := h3 p hp m k'
    refine ⟨⟨(q, k'), hq⟩, hpq, hqD, le_sup_left, le_sup_left.trans le_sup_right, hqV,
      fun r φ h5 h6 h7 ↦ (hj r φ h5 h6 h7).mono fun y hy ↦ ⟨hy.1, hy.2.1, ?_⟩⟩
    exact (hV (le_sup_right.trans le_sup_right)).trans hy.2.2
  choose t ht1 ht2 ht3 ht4 ht5 ht6 using step
  let s : ℕ → {s : Cond f F × ℕ // s.1 ∈ R} := fun n ↦ Nat.rec ⟨(p₀, 0), hp₀⟩ (fun m s ↦ t m s) n
  let p : ℕ → Cond f F := fun n ↦ (s n).val.1
  let k : ℕ → ℕ := fun n ↦ (s n).val.2
  have hp : Monotone p := monotone_nat_of_le_succ fun n ↦ ht1 n (s n)
  have hk : Monotone k := monotone_nat_of_le_succ fun n ↦ ht3 n (s n)
  have hnew : ∀ m, ∀ j ≥ m, (p j).K \ (p m).K ⊆ V (k (m + 1)) := by
    intro m j hj
    induction j, hj using Nat.le_induction with
    | base => exact fun y hy ↦ (hy.2 hy.1).elim
    | succ j hj ih =>
      rw [← diff_union (hp hj).1 (hp (Nat.le_succ j)).1]
      exact union_subset ih ((ht5 j (s j)).trans (hV (hk (by omega : m + 1 ≤ j + 1))))
  obtain ⟨q, hq⟩ := Cond.exists_limit hp (fun n ↦ h1 _ (s n).property) (fun O hO hxO ↦ by
      obtain ⟨m, hm⟩ := hV2 O hO hxO
      exact ⟨m, fun j hj ↦ (hnew m j hj).trans ((hV (ht4 m (s m))).trans hm)⟩)
    fun n φ hφ ↦ by
      obtain ⟨i, hi⟩ := hg _ (s n).property φ hφ
      have hin : n ≤ Nat.pair i n := Nat.right_le_pair i n
      refine ⟨Nat.pair i n, hin, _, hV1 _, hnew _, ?_⟩
      exact ht6 (Nat.pair i n) (s (Nat.pair i n)) (p n) φ (by rwa [Nat.unpair_pair]) hφ (hp hin)
  exact ⟨q, hq 0, fun n ↦ ⟨p (n + 1), (s (n + 1)).property, ht2 n (s n), hq (n + 1)⟩⟩

/-- Reflect a cofinal set at a point using the π-character of a compact intersection. -/
theorem reflect_near [T3Space X] (hF : Big f F) (h : Layered f) (p : Cond f F)
    (D : Set (Cond f F)) (B : F) :
    ∃ H : F, ∀ y ∈ H.val, ∃ R : Set (Cond f F), R.Countable ∧
      (IsCofinal D → ∀ V, IsOpen V → y ∈ V →
        ∃ q ∈ R, q ∈ D ∧ p ≤ q ∧ q.K \ p.K ⊆ B.val ∩ V) := by
  by_cases hd : IsCofinal D
  case neg => exact ⟨B, fun _ _ ↦ ⟨∅, countable_empty, fun hm ↦ (hd hm).elim⟩⟩
  choose A ha he using fun b : F ↦ p.exists_near hF h hd b.property
  let s : ℕ → F := fun n ↦ Nat.rec B (fun _ b ↦ ⟨_, hF.inter _ b.property _ (ha b)⟩) n
  let T (n) := (s n).val
  have hm : Antitone T := antitone_nat_of_succ_le fun _ ↦ inter_subset_left
  have htc (n) : IsClosed (T n) := hF.closed _ (s n).property
  refine ⟨⟨⋂ n, T n, hF.iInter h fun n ↦ (s n).property⟩, fun y hy ↦ ?_⟩
  let L := f ⁻¹' Iic (f y)
  let K := L ∩ ⋂ n, T n
  have hk : IsCompact K := (h.compact _).inter_right (isClosed_iInter htc)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have := h.tight
  have : CountablyTightSpace K := countablyTight_of_isEmbedding IsEmbedding.subtypeVal
  obtain ⟨P, ⟨hp, hr⟩, hc⟩ := CountablePiCharacter.of_compact.out (⟨y, le_refl (f y), hy⟩ : K)
  have hw (b : P) : ∃ W : Set X, IsOpen W ∧ (K ∩ W).Nonempty ∧
      ∀ z : K, z.val ∈ closure W → z ∈ b.val := by
    obtain ⟨u, hu⟩ := (hp _ b.property).2
    obtain ⟨U, ho, hu'⟩ := isOpen_induced_iff.mp (hp _ b.property).1
    have hv : u.val ∈ U := show u ∈ (Subtype.val : K → X) ⁻¹' U by rwa [hu']
    obtain ⟨W, hw, hcl, hs⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hv)
    refine ⟨interior W, isOpen_interior, ⟨_, u.property, mem_interior_iff_mem_nhds.mpr hw⟩, ?_⟩
    intro z hz
    rw [← hu']
    exact hs (closure_minimal interior_subset hcl hz)
  choose W hw hn hs using hw
  have hq (b : P) (n : ℕ) : ∃ q ∈ D, p ≤ q ∧ q.K \ p.K ⊆ T n ∩ (L ∩ W b) := by
    obtain ⟨z, ⟨hz, ht⟩, hzw⟩ := hn b
    exact he (s n) z (mem_iInter.mp ht (n+1)).2 _
      (((OmegaOne.isOpen_Iic _).preimage h.cont).inter (hw b)) ⟨hz, hzw⟩
  choose q hd' hle hsub using hq
  have : Countable P := hc.to_subtype
  refine ⟨_, countable_range (fun a : P × ℕ ↦ q a.1 a.2), fun _ V ho hyV ↦ ?_⟩
  obtain ⟨b, hb, hbv⟩ := hr _
    (ho.preimage (show Continuous (Subtype.val : K → X) from continuous_subtypeVal)) hyV
  let w : P := ⟨b, hb⟩
  have he' : Disjoint ((L ∩ closure (W w)) ∩ Vᶜ) (⋂ i, T i) := by
    refine disjoint_left.mpr fun z hz ht ↦ ?_
    exact hz.2 (hbv (hs w ⟨z, hz.1.1, ht⟩ hz.1.2))
  obtain ⟨n, hdn⟩ := (((h.compact (f y)).inter_right
    isClosed_closure).inter_right ho.isClosed_compl).elim_directed_family_closed
      T htc he' hm.directed_ge
  refine ⟨q w n, ⟨(w,n), rfl⟩, hd' w n, hle w n, fun z hz ↦ ?_⟩
  obtain ⟨hzT, hzL, hzw⟩ := hsub w n hz
  exact ⟨hm (Nat.zero_le n) hzT, of_not_not fun hh ↦
    disjoint_left.mp hdn ⟨⟨hzL, subset_closure hzw⟩, hh⟩ hzT⟩

/-- Countably many conditions, reservoirs, and captured points. -/
structure Position (f : X → OmegaOne) (F : Set (Set X)) where
  R : Set (Cond f F)
  J : Set F
  C : Set X
  rc : R.Countable
  jc : J.Countable
  cc : C.Countable

def Position.all (s : Position f F) (hF : Big f F) (h : Layered f) : F :=
  ⟨⋂₀ (Subtype.val '' s.J), hF.sInter h (s.jc.image _) (by rintro _ ⟨b, _, rfl⟩; exact b.property)⟩

structure Move (hF : Big f F) (h : Layered f)
    (G : Promise X → F) (H : Cond f F → Set (Cond f F) → F → F)
    (L : List (Set (Cond f F))) (s t : Position f F) : Prop where
  r : s.R ⊆ t.R
  j : s.J ⊆ t.J
  c : s.C ⊆ t.C
  all : s.all hF h ∈ t.J
  hits : (t.C ∩ (s.all hF h).val).Nonempty
  captures : ∀ p ∈ s.R, p.K ⊆ t.C
  bound : ∀ p ∈ s.R, ∀ z ∈ (t.all hF h).val, ∀ y ∈ p.K, f y < f z
  good : ∀ p ∈ s.R, ∀ φ ∈ p.P, G φ ∈ t.J
  near : ∀ p ∈ s.R, ∀ D ∈ L, ∀ B ∈ s.J, H p D B ∈ t.J
  close : ∀ p ∈ s.R, ∀ D ∈ L, IsCofinal D → ∀ B ∈ s.J, ∀ y ∈ s.C, y ∈ (H p D B).val →
    ∀ V, IsOpen V → y ∈ V → ∃ q ∈ t.R, q ∈ D ∧ p ≤ q ∧ q.K \ p.K ⊆ B.val ∩ V

theorem moves [T3Space X] (hF : Big f F) (h : Layered f) (G : Promise X → F) :
    ∃ H : Cond f F → Set (Cond f F) → F → F,
      ∀ L s, ∃ t, Move hF h G H L s t := by
  choose H hh using reflect_near hF h
  refine ⟨H, fun L s ↦ ?_⟩
  let Z := {D | D ∈ L}
  have hz : Z.Countable := (List.finite_toSet L).countable
  have : Countable s.R := s.rc.to_subtype
  have : Countable s.J := s.jc.to_subtype
  have : Countable s.C := s.cc.to_subtype
  have : Countable Z := hz.to_subtype
  let I := s.R × Z × s.J
  let b (i : I) := H i.1.val i.2.1.val i.2.2.val
  let Y := {a : I × s.C // a.2.val ∈ (b a.1).val}
  choose W hw he using fun a : Y ↦ hh a.val.1.1.val a.val.1.2.1.val a.val.1.2.2.val
    a.val.2.val a.property
  let R := s.R ∪ ⋃ a, W a
  obtain ⟨x, hx, _⟩ := hF.unb _ (s.all hF h).property ⊥
  let C := insert x (s.C ∪ ⋃ p : s.R, p.val.K)
  have hc : C.Countable := by
    refine (s.cc.union (countable_iUnion fun p ↦ ?_)).insert _
    obtain ⟨α, ha⟩ := p.val.bdd
    exact MapsTo.countable_of_injOn (show MapsTo f p.val.K (Iic α) from fun _ ↦ ha _)
      p.val.inj (OmegaOne.countable_Iic α)
  choose a ha using fun p : s.R ↦ p.val.bdd
  let T (p : s.R) : F := ⟨_, hF.tail h (succ (a p))⟩
  let J := insert (s.all hF h)
    (s.J ∪ range b ∪ range T ∪ (⋃ p : s.R, G '' p.val.P))
  have hj : J.Countable :=
    (((s.jc.union (countable_range b)).union (countable_range T)).union
      (countable_iUnion fun p ↦ p.val.countable.image _)).insert _
  refine ⟨⟨R, J, C, s.rc.union (countable_iUnion hw), hj, hc⟩, subset_union_left,
    fun _ hy ↦ .inr (.inl (.inl (.inl hy))), fun _ hy ↦ .inr (.inl hy),
    mem_insert _ _, ⟨x, mem_insert _ _, hx⟩, fun p hp _ hy ↦
    .inr (.inr (mem_iUnion.mpr ⟨⟨p,hp⟩, hy⟩)), ?_, ?_, ?_, ?_⟩
  · intro p hp z hz y hy
    have ht : T ⟨p,hp⟩ ∈ J := .inr (.inl (.inr (mem_range_self _)))
    exact lt_of_le_of_lt (ha ⟨p,hp⟩ y hy)
      ((lt_succ _).trans_le (hz _ (mem_image_of_mem Subtype.val ht)))
  · exact fun p hp φ hφ ↦ .inr (.inr (mem_iUnion.mpr ⟨⟨p,hp⟩, mem_image_of_mem _ hφ⟩))
  · exact fun p hp D hd B hb ↦ .inr (.inl (.inl (.inr
      ⟨(⟨p,hp⟩, ⟨D,hd⟩, ⟨B,hb⟩), rfl⟩)))
  · intro p hp D hd hD B hb y hy hY V ho hyv
    let i : Y := ⟨((⟨p,hp⟩, ⟨D,hd⟩, ⟨B,hb⟩), ⟨y,hy⟩), hY⟩
    obtain ⟨q, hq, hq'⟩ := he i hD V ho hyv
    exact ⟨q, .inr (mem_iUnion.mpr ⟨i, hq⟩), hq'⟩

/-- Countably many patches on a decreasing sequence of compacta. -/
theorem patches [T3Space X] (h : Layered f) (hp : PFA) {Z : ℕ → Set X}
    (hm : Antitone Z) (hn : ∀ n, (Z n).Nonempty) (hk : IsCompact (Z 0))
    (hc : ∀ n, IsClosed (Z n)) :
    ∃ x, (∀ n, x ∈ Z n) ∧ ∃ W : ℕ → Set X, Antitone W ∧
      (∀ n, IsOpen (W n) ∧ x ∈ W n) ∧ ∀ O, IsOpen O → x ∈ O → ∃ n, Z n ∩ W n ⊆ O := by
  let T := ⋂ n, Z n
  have ht : IsCompact T := hk.of_isClosed_subset (isClosed_iInter hc) (iInter_subset _ 0)
  have : CompactSpace T := isCompact_iff_compactSpace.mp ht
  have := h.tight
  have : CountablyTightSpace T := countablyTight_of_isEmbedding IsEmbedding.subtypeVal
  have : Nonempty T := (IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed Z
    (fun n ↦ hm (Nat.le_succ n)) hn hk hc).to_subtype
  obtain ⟨x, hx⟩ := exists_countable_character_of_pfa (X := T) hp
  obtain ⟨U, hu, hu'⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  choose V hv hv' using fun n ↦ isOpen_induced_iff.mp (hu n).2
  have hvx (n) : x.val ∈ V n :=
    show x ∈ (Subtype.val : T → X) ⁻¹' V n from (hv' n).symm ▸ (hu n).1
  choose A ha hcA hs using fun n ↦ exists_mem_nhds_isClosed_subset ((hv n).mem_nhds (hvx n))
  let W n := ⋂ i ∈ Finset.range (n+1), interior (A i)
  have hw : Antitone W := fun _ _ hle ↦ biInter_subset_biInter_left
    (Finset.range_mono (Nat.succ_le_succ hle))
  refine ⟨x.val, mem_iInter.mp x.property, W, hw, fun n ↦ ⟨isOpen_biInter_finset
    fun _ _ ↦ isOpen_interior, mem_iInter₂.mpr fun i _ ↦ mem_interior_iff_mem_nhds.mpr (ha i)⟩,
    fun O ho hxo ↦ ?_⟩
  obtain ⟨i, hi⟩ := hu'.mem_iff.mp ((ho.preimage
    (show Continuous (Subtype.val : T → X) from continuous_subtypeVal)).mem_nhds hxo)
  have hdis : Disjoint ((Z 0 ∩ A i) ∩ Oᶜ) (⋂ n, Z n) := by
    refine disjoint_left.mpr fun z hz ht ↦ ?_
    have hvz : (⟨z,ht⟩ : T) ∈ (Subtype.val : T → X) ⁻¹' V i := hs i hz.1.2
    exact hz.2 (hi ((hv' i) ▸ hvz))
  obtain ⟨n, hd⟩ := ((hk.inter_right (hcA i)).inter_right
    ho.isClosed_compl).elim_directed_family_closed Z hc hdis hm.directed_ge
  refine ⟨n ⊔ i, fun z hz ↦ of_not_not fun hno ↦ disjoint_left.mp hd
    ⟨⟨hm (Nat.zero_le _) hz.1, interior_subset ?_⟩, hno⟩ (hm le_sup_left hz.1)⟩
  exact mem_iInter₂.mp hz.2 i (Finset.mem_range.mpr (Nat.lt_succ_of_le le_sup_right))

theorem isProper [T3Space X] (hF : Big f F) (h : Layered f) (hpfa : PFA) :
    IsProper (Cond f F) := by
  intro p₀
  have h1 : ∀ φ : Promise X, ∃ G : F, IsPromise F φ →
      ∀ z ∈ G.val, Pos F {y ∈ φ.1 | ∃ U, IsOpen U ∧ z ∈ U ∧ G.val ∩ U ⊆ φ.2 y} := by
    intro φ
    by_cases hφ : IsPromise F φ
    · obtain ⟨A, ha, he⟩ := good hF h hφ
      exact ⟨⟨A, ha⟩, fun _ ↦ he⟩
    exact ⟨⟨_, hF.univ⟩, fun he ↦ (hφ he).elim⟩
  choose G hg using h1
  obtain ⟨H, hm⟩ := moves hF h G
  choose mv hmv using hm
  let run : List (Set (Cond f F)) → Position f F := fun L ↦
    List.rec ⟨{p₀}, ∅, ∅, countable_singleton _, countable_empty, countable_empty⟩
      (fun D L s ↦ mv (D :: L) s) L
  refine ⟨fun L ↦ (run L.reverse).R, fun L ↦ (run _).rc, fun D hD ↦ ?_⟩
  let L : ℕ → List (Set (Cond f F)) := fun n ↦ ((List.range n).map D).reverse
  let s : ℕ → Position f F := fun n ↦ run (L n)
  have hL : ∀ n, L (n + 1) = D n :: L n := fun n ↦ by
    simp [L, List.range_succ]
  have hs : ∀ n, Move hF h G H (D n :: L n) (s n) (s (n + 1)) := fun n ↦ by
    have h3 : s (n + 1) = mv (D n :: L n) (s n) := by
      change run (L (n + 1)) = _
      rw [hL]
    rw [h3]
    exact hmv _ _
  have hDL : ∀ j n, j ≤ n → D j ∈ D n :: L n := fun j n hj ↦ by
    rw [← hL, List.mem_reverse, List.mem_map]
    exact ⟨j, List.mem_range.2 (by omega), rfl⟩
  have hR : Monotone fun n ↦ (s n).R := monotone_nat_of_le_succ fun n ↦ (hs n).r
  have hJ : Monotone fun n ↦ (s n).J := monotone_nat_of_le_succ fun n ↦ (hs n).j
  have hC : Monotone fun n ↦ (s n).C := monotone_nat_of_le_succ fun n ↦ (hs n).c
  let R := ⋃ n, (s n).R
  let C := ⋃ n, (s n).C
  let A n := (s n).all hF h
  let Z (n) := closure (C ∩ (A n).val)
  have ha : Antitone fun n ↦ (A n).val := fun _ _ hle ↦ sInter_subset_sInter (image_mono (hJ hle))
  have hz : Antitone Z := fun _ _ hle ↦ closure_mono (inter_subset_inter_right C (ha hle))
  have hn (n) : (Z n).Nonempty := by
    obtain ⟨y, hy, hy'⟩ := (hs n).hits
    exact ⟨y, subset_closure ⟨mem_iUnion.mpr ⟨_,hy⟩, hy'⟩⟩
  have hk : IsCompact (Z 0) := by
    have hcc : C.Countable := countable_iUnion fun n ↦ (s n).cc
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hcc.image f)
    exact (h.compact a).of_isClosed_subset isClosed_closure (closure_minimal
      (fun y hy ↦ ha (mem_image_of_mem f hy.1)) (isClosed_Iic.preimage h.cont))
  obtain ⟨x, hx, W, hw, ho, he⟩ := patches h hpfa hz hn hk (fun _ ↦ isClosed_closure)
  have hza (n) : Z n ⊆ (A n).val :=
    closure_minimal inter_subset_right (hF.closed _ (A n).property)
  have hj {n} {B : F} (hb : B ∈ (s n).J) : Z n ⊆ B.val :=
    (hza n).trans (sInter_subset_of_mem (mem_image_of_mem Subtype.val hb))
  let V n := Z n ∩ W n
  have hv : Antitone V := fun _ _ hle ↦ inter_subset_inter (hz hle) (hw hle)
  have f1 : ∀ p ∈ R, ∀ y ∈ p.K, f y < f x := by
    intro p hp
    obtain ⟨n, hnp⟩ := mem_iUnion.mp hp
    exact (hs n).bound p hnp x (hza _ (hx _))
  have f2 : ∀ p ∈ R, ∀ φ ∈ p.P, Pos F {y ∈ φ.1 | ∃ n, V n ⊆ φ.2 y} := by
    intro p hp φ hφ
    obtain ⟨n, hnp⟩ := mem_iUnion.mp hp
    have hh := hj ((hs n).good p hnp φ hφ)
    refine (hg φ (p.prom φ hφ) x (hh (hx _))).mono ?_
    rintro y ⟨hy, U, hu, hxu, hsub⟩
    obtain ⟨k, hk⟩ := he U hu hxu
    exact ⟨hy, k ⊔ (n+1), fun z hz' ↦ hsub
      ⟨hh (hz le_sup_right hz'.1), hk (hv le_sup_left hz')⟩⟩
  have f3 : ∀ p ∈ R, ∀ j k, ∃ q ∈ R, q ∈ D j ∧ p ≤ q ∧ q.K \ p.K ⊆ V k := by
    intro p hp j k
    obtain ⟨a, hap⟩ := mem_iUnion.mp hp
    let n := a ⊔ j ⊔ (k+1)
    have h1 : a ≤ n := le_sup_left.trans le_sup_left
    have h2 : j ≤ n := le_sup_right.trans le_sup_left
    have h3 : k+1 ≤ n := le_sup_right
    have hb : A k ∈ (s n).J := hJ h3 (hs k).all
    have hh := (hs n).near p (hR h1 hap) _ (hDL j n h2) _ hb
    obtain ⟨y, hyw, hyc, hya⟩ := mem_closure_iff.mp (hx (n+1)) _ (ho k).1 (ho k).2
    obtain ⟨b, hyb⟩ := mem_iUnion.mp hyc
    let m := n ⊔ b
    have hm : n ≤ m := le_sup_left
    obtain ⟨q, hq, hqd, hpq, hqv⟩ := (hs m).close p (hR (h1.trans hm) hap) _
      (hDL j m (h2.trans hm)) (hD j) _ (hJ hm hb) y (hC le_sup_right hyb)
      (hj hh (subset_closure ⟨hyc,hya⟩)) _ (ho k).1 hyw
    refine ⟨q, mem_iUnion.mpr ⟨_,hq⟩, hqd, hpq, fun z hzz ↦ ?_⟩
    have hzc : z ∈ C := mem_iUnion.mpr ⟨_, (hs (m+1)).captures q hq hzz.1⟩
    exact ⟨subset_closure ⟨hzc, (hqv hzz).1⟩, (hqv hzz).2⟩
  obtain ⟨q, hq, hq'⟩ := exists_fusion (R := R) (D := D) (x := x)
    (countable_iUnion fun n ↦ (s n).rc) hF h f1 hv (fun n ↦ ⟨hx n, (ho n).2⟩)
      he f2 f3 (mem_iUnion.mpr ⟨0, mem_singleton p₀⟩)
  refine ⟨q, hq, fun n r hqr ↦ ?_⟩
  obtain ⟨p, hpR, hpD, hpq⟩ := hq' n
  obtain ⟨m, hm⟩ := mem_iUnion.mp hpR
  exact ⟨p, ⟨hpD, mem_iUnion.mpr ⟨m, hR (Nat.le_succ m) hm⟩⟩, r, le_rfl, hpq.trans hqr⟩

/-- Under the Proper Forcing Axiom there is a closed unbounded set on which the map is
injective. -/
theorem exists_thread (hPFA : PFA) [T3Space X] (h : Layered f) :
    ∃ E : Set X, IsClosed E ∧ InjOn f E ∧ Unb f E := by
  obtain ⟨F, hF⟩ := h.exists_big
  let D : OmegaOne → Set (Cond f F) := fun α ↦ {p | ∃ x ∈ p.K, α < f x}
  have hD : ∀ d ∈ range D, IsCofinal d := by
    rintro _ ⟨α, rfl⟩ p
    obtain ⟨q, hq, h1⟩ := p.exists_ge hF h α
    exact ⟨q, h1, hq⟩
  have hc : #(range D) ≤ ℵ₁ :=
    Cardinal.mk_range_le.trans (OrdinalCardinalities.omegaOne).le
  obtain ⟨G, hG, hGD⟩ := pfa_iff_cofinal.1 hPFA (Cond f F) (isProper hF h hPFA) (range D) hD hc
  -- the conditions in the filter have the same initial parts
  have key : ∀ p ∈ G, ∀ q ∈ G, ∀ x ∈ p.K, ∀ y ∈ q.K, f y ≤ f x → y ∈ p.K := by
    intro p hp q hq x hx y hy hyx
    obtain ⟨r, -, hpr, hqr⟩ := hG.2.1 p hp q hq
    by_contra h1
    exact not_lt.2 hyx (hpr.2.1 y ⟨hqr.1 hy, h1⟩ x hx)
  refine ⟨⋃ p ∈ G, p.K, isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun y hy ↦ ?_), ?_, fun α ↦ ?_⟩
  · obtain ⟨p, hp, x, hx, hyx⟩ := hGD _ ⟨f y, rfl⟩
    have h1 : y ∉ p.K := fun h ↦ hy (mem_iUnion₂.2 ⟨p, hp, h⟩)
    filter_upwards [p.closed.isOpen_compl.mem_nhds h1,
      ((OmegaOne.isOpen_Iic (f y)).preimage h.cont).mem_nhds (le_refl (f y))] with z hz hz' hzE
    obtain ⟨q, hq, hzq⟩ := mem_iUnion₂.1 hzE
    exact hz (key p hp q hq x hx z hzq ((show f z ≤ f y from hz').trans hyx.le))
  · intro x hx y hy hxy
    obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.1 hx
    obtain ⟨q, hq, hyq⟩ := mem_iUnion₂.1 hy
    exact p.inj hxp (key p hp q hq x hxp y hyq hxy.ge) hxy
  · obtain ⟨p, hp, x, hx, h1⟩ := hGD _ ⟨α, rfl⟩
    exact ⟨x, mem_iUnion₂.2 ⟨p, hp, hx⟩, h1⟩


/-- Under the Proper Forcing Axiom the space contains a closed copy of the space of countable
ordinals. -/
theorem exists_closedEmbedding (hPFA : PFA) [T3Space X] (h : Layered f) :
    ∃ e : OmegaOne → X, IsClosedEmbedding e := by
  obtain ⟨E, hE, hinj, hunb⟩ := exists_thread hPFA h
  have hf : IsClosedMap f := ThreadPFA.isClosedMap_of_compact h.cont h.compact
  obtain ⟨g, hg, hg', hgE⟩ := ThreadPFA.exists_enum (hf E hE) fun α ↦
    let ⟨x, hx, h1⟩ := hunb α
    ⟨f x, ⟨x, hx, rfl⟩, h1⟩
  have h1 : ∀ α, ∃ x ∈ E, f x = g α := fun α ↦ hgE.subset (mem_range_self α)
  choose e he he' using h1
  have hgc : IsClosedMap g := ThreadPFA.isClosedMap_of_compact hg' fun α ↦
    (OmegaOne.isCompact_Iic α).of_isClosed_subset (isClosed_Iic.preimage hg')
      fun β hβ ↦ hg.le_apply.trans hβ
  refine ⟨e, .of_continuous_injective_isClosedMap (continuous_iff_isClosed.2 fun C hC ↦ ?_)
    (fun α β hαβ ↦ hg.injective (by rw [← he', ← he', hαβ])) fun C hC ↦ ?_⟩
  · have h2 : e ⁻¹' C = g ⁻¹' (f '' (C ∩ E)) := by
      ext α
      constructor
      · exact fun hα ↦ ⟨e α, ⟨hα, he α⟩, he' α⟩
      · rintro ⟨x, ⟨hx, hxE⟩, h3⟩
        change e α ∈ C
        rwa [hinj (he α) hxE ((he' α).trans h3.symm)]
    rw [h2]
    exact (hf _ (hC.inter hE)).preimage hg'
  · have h2 : e '' C = E ∩ f ⁻¹' (g '' C) := by
      ext x
      constructor
      · rintro ⟨α, hα, rfl⟩
        exact ⟨he α, α, hα, (he' α).symm⟩
      · rintro ⟨hx, α, hα, h3⟩
        exact ⟨α, hα, hinj (he α) hx ((he' α).trans h3)⟩
    rw [h2]
    exact hE.inter ((hgc C hC).preimage h.cont)

/-- Eisworth's perfect preimage theorem under PFA, in the form with compact
inverse images of initial segments. -/
public theorem perfectPreimage (hp : PFA) [T3Space X] [CountablyTightSpace X]
    (hc : Continuous f) (hs : Surjective f) (hk : ∀ a, IsCompact (f ⁻¹' Iic a)) :
    ∃ e : OmegaOne → X, IsClosedEmbedding e := by
  refine exists_closedEmbedding hp (f := f) ⟨hc, hk, fun a ↦ ?_, inferInstance⟩
  obtain ⟨x, hx⟩ := hs (succ a)
  exact ⟨x, hx.symm ▸ lt_succ a⟩

/-- Each initial segment is the closure of a countable set. -/
private def SmallLayers (f : X → OmegaOne) : Prop :=
  ∀ a, ∃ D : Set X, D.Countable ∧ closure D = f ⁻¹' Iic a

private theorem projection (B : Blocks X) :
    ∃ (Y : Set X) (f : Y → OmegaOne), Continuous f ∧ Surjective f ∧ SmallLayers f ∧
      ∀ a, IsClosed (Subtype.val '' (f ⁻¹' Iic a)) := by
  let Y := ⋃ a, B.initial a
  have hne (x : Y) : {a | x.val ∈ B.initial a}.Nonempty := mem_iUnion.mp x.property
  let f (x : Y) := wellFounded_lt.min _ (hne x)
  have eq (x : Y) (a) : f x ≤ a ↔ x.val ∈ B.initial a :=
    ⟨fun h ↦ B.mono h (wellFounded_lt.min_mem _ (hne x)), fun hx ↦
      WellFoundedLT.min_le (s := {b | x.val ∈ B.initial b}) (x := a) hx⟩
  have cl (a) : f ⁻¹' Iic a = Subtype.val ⁻¹' B.initial a := Set.ext fun x ↦ eq x a
  have op (a) : f ⁻¹' Iic a = Subtype.val ⁻¹' (B.tail a)ᶜ := by
    rw [cl a]
    refine Set.ext fun x ↦ ⟨fun hx ↦ disjoint_left.mp (B.disjoint a) hx, fun hx ↦ ?_⟩
    obtain ⟨b, hb⟩ := mem_iUnion.mp x.property
    exact (B.initial_subset b a hb).resolve_right hx
  refine ⟨Y, f, OrderTopology.continuous_iff.mpr fun a ↦ ⟨?_, ?_⟩,
    fun a ↦ ?_, fun a ↦ ?_, fun a ↦ ?_⟩
  · rw [← compl_Iic, preimage_compl, cl a]
    exact (isClosed_closure.preimage continuous_subtypeVal).isOpen_compl
  · have he : f ⁻¹' Iio a = ⋃ b < a, f ⁻¹' Iic b := by
      ext x
      exact ⟨fun hx ↦ mem_iUnion₂.mpr ⟨f x, hx, le_refl (f x)⟩, fun hx ↦ by
        obtain ⟨b, hb, hx⟩ := mem_iUnion₂.mp hx
        exact lt_of_le_of_lt hx hb⟩
    rw [he]
    refine isOpen_iUnion fun b ↦ isOpen_iUnion fun _ ↦ ?_
    rw [op b]
    exact isClosed_closure.isOpen_compl.preimage continuous_subtypeVal
  · have hm := B.range_subset_layer a (mem_range_self 0)
    let x : Y := ⟨_, mem_iUnion.mpr ⟨a, hm.1⟩⟩
    refine ⟨x, le_antisymm ((eq x a).mpr hm.1) (le_of_not_gt fun h ↦ ?_)⟩
    exact disjoint_left.mp (B.disjoint (f x)) ((eq x _).mp le_rfl) (mem_iInter₂.mp hm.2 _ h)
  · let A := ⋃ b ≤ a, range (B.point b)
    have hc : A.Countable := (OmegaOne.countable_Iic a).biUnion fun b _ ↦ countable_range _
    have hs : A ⊆ Y := (show A ⊆ B.initial a from subset_closure).trans (subset_iUnion _ a)
    refine ⟨Subtype.val ⁻¹' A, hc.preimage Subtype.val_injective, ?_⟩
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, cl,
      image_preimage_eq_of_subset (by rwa [Subtype.range_val])]
    rfl
  · rw [cl, image_preimage_eq_inter_range, Subtype.range_val,
      inter_eq_self_of_subset_left (subset_iUnion B.initial a)]
    exact isClosed_closure

/-- Under PFA every countably compact T₅ space is compact or contains ω₁. -/
public theorem proved (hp : PFA) : PearlC59T5CountablyCompactIsCompactOrOmegaOne := by
  intro X t ht hcc
  by_cases hc : CompactSpace X
  · exact Or.inl hc
  have ex : ∃ x : OrdinalCombinatorics.OmegaOne → X, IsFreeSeq x := by
    by_contra! hn
    exact hc (compact_tight_of_pfa_no_free hp hn).1
  obtain ⟨x, hx⟩ := ex
  obtain ⟨B⟩ := Blocks.of_free hx
  obtain ⟨Y, f, hf, hs, hl, hclosed⟩ := projection B
  have hk (a) : IsCompact (f ⁻¹' Iic a) := by
    obtain ⟨D, hd, he⟩ := hl a
    rw [← he, Subtype.isCompact_iff, IsInducing.subtypeVal.closure_eq_preimage_closure_image,
      image_preimage_eq_inter_range, Subtype.range_val]
    have hsub : closure (Subtype.val '' D) ⊆ Y := by
      have hd' : D ⊆ f ⁻¹' Iic a := subset_closure.trans he.le
      exact (closure_minimal (image_mono hd') (hclosed a)).trans
        (fun _ ⟨y, _, hy⟩ ↦ hy ▸ y.property)
    rw [inter_eq_self_of_subset_left hsub]
    exact (closure_compact_frechet_of_pfa_t5 hp (hd.image _)).1
  have : CountablyCompactSpace Y := countablyCompactSpace_of_omegaBounded fun s hsc ↦ by
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hsc.image f)
    exact (hk a).of_isClosed_subset isClosed_closure
      (closure_minimal (fun _ hy ↦ ha (mem_image_of_mem f hy)) (isClosed_Iic.preimage hf))
  have : CountablyTightSpace Y := by
    constructor
    intro A y hy
    let L := f ⁻¹' Iic (f y)
    have ho : IsOpen L := (OmegaOne.isOpen_Iic _).preimage hf
    have hyl : y ∈ L := le_refl (f y)
    have : FrechetUrysohnSpace L := by
      obtain ⟨D, hd, he⟩ := hl (f y)
      unfold L
      rw [← he]
      exact (closure_compact_frechet_of_pfa_t5 hp hd).2
    let v := (Subtype.val : L → Y)
    have hy' : (⟨y, hyl⟩ : L) ∈ closure (v ⁻¹' A) := by
      rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
      change y ∈ closure (v '' (v ⁻¹' A))
      refine mem_closure_iff.mpr fun U hu hyu ↦ ?_
      obtain ⟨z, ⟨hz, hzl⟩, hz'⟩ := mem_closure_iff.mp hy _ (hu.inter ho) ⟨hyu, hyl⟩
      exact ⟨z, hz, ⟨z, hzl⟩, hz', rfl⟩
    obtain ⟨u, hu, hlim⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hy'
    exact ⟨range (v ∘ u), range_subset_iff.mpr hu, countable_range _,
      mem_closure_of_tendsto (continuous_subtypeVal.continuousAt.tendsto.comp hlim)
        (.of_forall fun n ↦ mem_range_self n)⟩
  obtain ⟨e, he⟩ := perfectPreimage hp hf hs hk
  exact Or.inr ⟨_, IsEmbedding.subtypeVal.comp he.isEmbedding⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp3703
