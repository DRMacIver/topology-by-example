/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Cardinals.Basic
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.NatEmbedding
public import Mathlib.Topology.DerivedSet
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Local open-set counts and countable disjoint families

Cardinal bounds for disjoint open families and for points with large neighborhoods.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Cardinal Set Topology TopologicalSpace Function Filter
open scoped Cardinal
namespace TopologyByExample.ShelahOpenCount

/-- The type of open subsets of the space. -/
abbrev O (X : Type) [TopologicalSpace X] := {s : Set X // IsOpen s}

/-- The open subsets contained in a given open set. -/
def inside {X : Type} [TopologicalSpace X] (u : O X) := {s : O X // s.val ⊆ u.val}

/-- The union of a family of choices of open subsets. -/
def glue {X ι : Type} [TopologicalSpace X] (u : ι → O X) (v : ∀ i, inside (u i)) : O X :=
  ⟨⋃ i, (v i).val.val, isOpen_iUnion fun i => (v i).val.property⟩

theorem injective_glue {X ι : Type} [TopologicalSpace X] (u : ι → O X)
    (h : Pairwise fun i j => Disjoint (u i).val (u j).val) : Injective (glue u) := by
  intro a b e
  have pick (v : ∀ i, inside (u i)) (i : ι) :
      (glue u v).val ∩ (u i).val = (v i).val.val := by
    ext x
    constructor
    · rintro ⟨hx,hu⟩
      obtain ⟨j,hj⟩ := mem_iUnion.mp hx
      by_cases he : i = j
      · subst j; exact hj
      · exact (Set.disjoint_left.mp (h he) hu ((v j).property hj)).elim
    · intro hx
      exact ⟨mem_iUnion.mpr ⟨i,hx⟩,(v i).property hx⟩
  funext i
  apply Subtype.ext
  apply Subtype.ext
  rw [← pick a, e, pick b]

theorem prod_open_le {X ι : Type} [TopologicalSpace X] (u : ι → O X)
    (h : Pairwise fun i j => Disjoint (u i).val (u j).val) :
    prod (fun i => #(inside (u i))) ≤ #{U : Set X | IsOpen U} := by
  rw [← mk_pi]
  exact mk_le_of_injective (injective_glue u h)

theorem prod_power_nat (A : ℕ → Type) (hm : Monotone fun n => #(A n)) :
    (#(∀ n, A n)) ^ ℵ₀ = #(∀ n, A n) := by
  classical
  let emb (i j : ℕ) : A j ↪ A (Nat.pair i j) := ((le_def _ _).mp (hm (Nat.right_le_pair i j))).some
  let enc (f : ℕ → ∀ n, A n) (p : ℕ × ℕ) : A (Nat.pairEquiv p) :=
    emb p.1 p.2 (f p.1 p.2)
  have hinj : Injective enc := by
    intro f g e
    funext i j
    exact (emb i j).injective (congrFun e (i,j))
  apply le_antisymm _ (self_le_power _ one_le_aleph0)
  have h := mk_le_of_injective hinj
  rw [mk_arrow, mk_nat, lift_id, lift_id] at h
  exact h.trans_eq (mk_congr (Equiv.piCongrLeft A Nat.pairEquiv))

/-- Points at which every open neighborhood has at least κ open subsets. -/
def largePoints {X : Type} [TopologicalSpace X] (κ : Cardinal) : Set X :=
  {x | ∀ u : O X, x ∈ u.val → κ ≤ #(inside u)}

/-- In a compact Hausdorff space, for a decreasing sequence of infinite sets `P n` there are
pairwise disjoint open sets `U n` with each `U n` meeting `P n`. -/
theorem disjoint_meeting_nested {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    (P : ℕ → Set X) (hdec : Antitone P) (hinf : ∀ n, (P n).Infinite) :
    ∃ U : ℕ → O X, (∀ n, ((P n) ∩ (U n).val).Nonempty) ∧
      Pairwise (fun i j => Disjoint (U i).val (U j).val) := by
  classical
  obtain ⟨x,hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n => derivedSet (P n)) (fun n => derivedSet_mono _ _ (hdec (Nat.le_succ n)))
    (fun n => (hinf n).exists_accPt_principal) (isClosed_derivedSet _).isCompact
    (fun _ => isClosed_derivedSet _)
  let good (p : ℕ × O X) := (P p.1 ∩ p.2.val).Nonempty ∧ p.2.valᶜ ∈ 𝓝 x
  let dis (p q : ℕ × O X) := p.1 < q.1 ∧ Disjoint p.2.val q.2.val
  have step (S : Finset (ℕ × O X)) (hS : ∀ p ∈ S, good p) :
      ∃ p, good p ∧ ∀ v ∈ S, dis v p := by
    let N := S.sup Prod.fst + 1
    let T := ⋂ u ∈ S, interior u.2.valᶜ
    have hT : IsOpen T := isOpen_biInter_finset fun _ _ => isOpen_interior
    have hTx : x ∈ T := mem_iInter₂.mpr (fun p hp =>
      mem_interior_iff_mem_nhds.mpr (hS p hp).2)
    obtain ⟨y,⟨hy,hyp⟩,hne⟩ := accPt_iff_nhds.mp (mem_iInter.mp hx N) T (hT.mem_nhds hTx)
    obtain ⟨V,W,hV,hW,hyV,hxW,hVW⟩ := t2_separation hne
    refine ⟨⟨N,⟨V ∩ T,hV.inter hT⟩⟩,⟨⟨y,hyp,hyV,hy⟩,mem_of_superset (hW.mem_nhds hxW) ?_⟩,?_⟩
    · exact fun z hz hw => Set.disjoint_left.mp hVW hw.1 hz
    · intro p hp
      exact ⟨Nat.lt_succ_of_le (Finset.le_sup hp),Set.disjoint_left.mpr fun z hz hw =>
        (interior_subset (mem_iInter₂.mp hw.2 p hp)) hz⟩
  obtain ⟨p,hg,hd⟩ := exists_seq_of_forall_finset_exists good dis step
  have hm : StrictMono fun n => (p n).1 := fun i j hij => (hd i j hij).1
  refine ⟨fun n => (p n).2, ?_, ?_⟩
  · intro n
    exact (hg n).1.mono (inter_subset_inter_left _ (hdec (hm.id_le n)))
  · intro i j hne
    rcases lt_or_gt_of_ne hne with hi|hi
    · exact (hd i j hi).2
    · exact (hd j i hi).2.symm

theorem finite_locus_at_some_stage {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    (A : ℕ → Type) [hA : ∀ n, Nonempty (A n)] (hm : Monotone fun n => #(A n))
    (hbad : #{U : Set X | IsOpen U} < (⨆ n, #(A n)) ^ ℵ₀) :
    ∃ n, (largePoints (X := X) #(A n)).Finite := by
  by_contra! hn
  let P := fun n => largePoints (X := X) #(A n)
  have hdec : Antitone P := by
    intro i j hij x hx u hu
    exact (hm hij).trans (hx u hu)
  obtain ⟨U,hU,hd⟩ := disjoint_meeting_nested P hdec hn
  have hc (i : ℕ) : #(A i) ≤ #(inside (U i)) := by
    obtain ⟨x,hx,hxu⟩ := hU i
    exact hx _ hxu
  have hle (i : ℕ) : #(A i) ≤ #(∀ i, A i) := by
    apply mk_le_of_surjective (f := fun f : (∀ j, A j) => f i)
    intro a
    exact ⟨Function.update (fun j => (hA j).some) i a, Function.update_self ..⟩
  apply hbad.not_ge
  calc
    (⨆ n, #(A n)) ^ ℵ₀ ≤ (#(∀ i, A i)) ^ ℵ₀ := power_le_power_right (ciSup_le hle)
    _ = #(∀ i, A i) := prod_power_nat A hm
    _ = _ := mk_pi A
    _ ≤ _ := prod_le_prod _ _ hc
    _ ≤ _ := prod_open_le U hd

/-- If an infinite cardinal `M ≥ ℵ₀ ^ ℵ₀` satisfies `M < M ^ ℵ₀`, there is an increasing
sequence of infinite cardinals, each with countable power at most `M`, whose supremum has
countable power above `M`. -/
theorem critical_sequence {M : Cardinal.{0}} (hM : ℵ₀ ^ ℵ₀ ≤ M) (hbad : M < M ^ ℵ₀) :
    ∃ A : ℕ → Type, (∀ n, Nonempty (A n)) ∧ Monotone (fun n => #(A n)) ∧
      (∀ n, ℵ₀ ≤ #(A n) ∧ #(A n) ^ ℵ₀ ≤ M) ∧ M < (⨆ n, #(A n)) ^ ℵ₀ := by
  classical
  let B := {c : Cardinal.{0} | M < c ^ ℵ₀}
  let m := sInf B
  have hmin {a : Cardinal} (h : a < m) : a ^ ℵ₀ ≤ M := by
    by_contra! hh
    exact h.not_ge (csInf_le' (s := B) hh)
  have hbh : M < m ^ ℵ₀ := csInf_mem (s := B) ⟨M,hbad⟩
  have hmM : m ≤ M := csInf_le' (s := B) hbad
  have hm : ℵ₀ < m := by
    by_contra! hh
    exact hbh.not_ge ((power_le_power_right hh).trans hM)
  let I := m.ord.ToType
  have hI : #I = m := mk_ord_toType _
  have : NoMaxOrder I := Cardinal.noMaxOrder hm.le
  have hi (a : I) : #(Iio a) < m := by
    apply lt_of_lt_of_eq _ hI
    apply mk_Iio_lt
    simp [I]
  have exists_cofin : ∃ f : ℕ → I, ∀ a, ∃ n, a < f n := by
    by_contra! h
    have hbnd (f : ℕ → I) : ∃ a, ∀ n, f n < a := by
      obtain ⟨a,ha⟩ := h f
      obtain ⟨b,hb⟩ := exists_gt a
      exact ⟨b,fun n => (ha n).trans_lt hb⟩
    choose bound hb using hbnd
    let enc (f : ℕ → I) : Σ a : I, ℕ → Iio a :=
      ⟨bound f,fun n => ⟨f n,hb f n⟩⟩
    have inj : Injective enc := by
      intro f g hfg
      funext i
      exact congrArg (fun q : Σ a : I, ℕ → Iio a => (q.2 i).val) hfg
    apply hbh.not_ge
    calc m ^ ℵ₀ = #(ℕ → I) := by simp [hI]
         _ ≤ _ := mk_le_of_injective inj
         _ = _ := mk_sigma _
         _ ≤ _ := sum_le_sum _ (fun _ : I => M) fun a => by simpa using hmin (hi a)
         _ = m * M := by simp [hI,sum_const]
         _ ≤ M * M := by gcongr
         _ = _ := mul_eq_self (hm.le.trans hmM)
  obtain ⟨f,hf⟩ := exists_cofin
  let g : ℕ → I := Nat.rec (f 0) (fun n a => max a (f (n+1)))
  have hfg : ∀ n, f n ≤ g n
    | 0 => le_rfl
    | n+1 => le_max_right ..
  have hg : Monotone g := monotone_nat_of_le_succ fun _ => le_max_left ..
  let A (n : ℕ) := ℕ ⊕ Iio (g n)
  have hcard (n : ℕ) : #(A n) = ℵ₀ + #(Iio (g n)) := by simp [A]
  have ha (n : ℕ) : ℵ₀ ≤ #(A n) := by rw [hcard]; exact self_le_add_right ..
  have hu : (⋃ n, Iio (g n)) = (univ : Set I) := by
    apply eq_univ_of_forall
    intro a
    obtain ⟨n,hn⟩ := hf a
    exact mem_iUnion.mpr ⟨n,hn.trans_le (hfg n)⟩
  have hsup : m ≤ ⨆ n, #(A n) := by
    have hb := mk_iUnion_le_sum_mk (f := fun n => Iio (g n))
    rw [hu,mk_univ,hI] at hb
    refine hb.trans ((sum_le_sum _ (fun _ : ℕ => ⨆ n, #(A n)) ?_).trans_eq ?_)
    · intro n
      apply le_trans _ (le_ciSup bddAbove_of_small n)
      rw [hcard]
      exact self_le_add_left ..
    · simp only [sum_const,lift_id,mk_nat]
      exact aleph0_mul_eq ((ha 0).trans (le_ciSup bddAbove_of_small 0))
  refine ⟨A,fun _ => ⟨Sum.inl 0⟩,?_,?_,hbh.trans_le (power_le_power_right hsup)⟩
  · intro i j hij
    change #(A i) ≤ #(A j)
    rw [hcard,hcard]
    gcongr
    exact mk_le_mk_of_subset (Iio_subset_Iio (hg hij))
  · intro n
    exact ⟨ha n,hmin ((hcard n).trans_lt (add_lt_of_lt hm.le hm (hi _)))⟩

/-- An infinite Hausdorff space has at least `ℵ₀ ^ ℵ₀` open subsets. -/
theorem continuum_bound (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X] :
    ℵ₀ ^ ℵ₀ ≤ #{U : Set X | IsOpen U} := by
  obtain ⟨U,hi,ho,hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint X
  let u (n : ℕ) : O X := ⟨U n,ho n⟩
  have hb (n : ℕ) : 2 ≤ #(inside (u n)) := by
    apply two_le_iff_one_lt.mpr
    apply one_lt_iff_nontrivial.mpr
    exact ⟨⟨⟨⟨∅,isOpen_empty⟩,empty_subset _⟩,⟨u n,Subset.rfl⟩,
      fun h => (hi n).nonempty.ne_empty ((congrArg (fun q : inside (u n) => q.val.val) h).symm)⟩⟩
  calc ℵ₀ ^ ℵ₀ = 2 ^ ℵ₀ := aleph0_power_aleph0.trans two_power_aleph0.symm
       _ = prod (fun _ : ℕ => (2 : Cardinal)) := by simp
       _ ≤ _ := prod_le_prod _ _ hb
       _ ≤ _ := prod_open_le u hd

theorem inside_mono {X : Type} [TopologicalSpace X] {u v : O X} (hu : u.val ⊆ v.val) :
    #(inside u) ≤ #(inside v) := by
  let enc (s : inside u) : inside v := ⟨s.val,s.property.trans hu⟩
  exact mk_le_of_injective (f := enc) fun _ _ e =>
      Subtype.ext (congrArg (fun s : inside v => s.val) e)

end TopologyByExample.ShelahOpenCount
