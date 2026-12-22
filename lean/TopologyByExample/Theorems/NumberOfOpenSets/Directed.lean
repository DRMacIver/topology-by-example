/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.NatEmbedding
public import TopologyByExample.Cardinals.Basic

/-!
# `TopologyByExample.Theorems.NumberOfOpenSets.Directed`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Splitting
section _Consolidated_001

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
    simp only [mk_toType, card_ord, Ordinal.type_toType, I]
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
    calc m ^ ℵ₀ = #(ℕ → I) := by simp only [mk_pi, hI, prod_const, lift_eq_id, id_eq, mk_eq_aleph0]
         _ ≤ _ := mk_le_of_injective inj
         _ = _ := mk_sigma _
         _ ≤ _ := sum_le_sum _ (fun _ : I => M) fun a => by simpa using hmin (hi a)
         _ = m * M := by simp only [sum_const, lift_eq_id, hI, id_eq]
         _ ≤ M * M := by gcongr
         _ = _ := mul_eq_self (hm.le.trans hmM)
  obtain ⟨f,hf⟩ := exists_cofin
  let g : ℕ → I := Nat.rec (f 0) (fun n a => max a (f (n+1)))
  have hfg : ∀ n, f n ≤ g n
    | 0 => le_rfl
    | n+1 => le_max_right ..
  have hg : Monotone g := monotone_nat_of_le_succ fun _ => le_max_left ..
  let A (n : ℕ) := ℕ ⊕ Iio (g n)
  have hcard (n : ℕ) : #(A n) = ℵ₀ + #(Iio (g n)) := by simp only [mk_sum, lift_eq_id,
      mk_eq_aleph0, id_eq, A]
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
       _ = prod (fun _ : ℕ => (2 : Cardinal)) := by simp only [two_power_aleph0, prod_const,
           lift_eq_id, id_eq, mk_eq_aleph0]
       _ ≤ _ := prod_le_prod _ _ hb
       _ ≤ _ := prod_open_le u hd

theorem inside_mono {X : Type} [TopologicalSpace X] {u v : O X} (hu : u.val ⊆ v.val) :
    #(inside u) ≤ #(inside v) := by
  let enc (s : inside u) : inside v := ⟨s.val,s.property.trans hu⟩
  exact mk_le_of_injective (f := enc) fun _ _ e =>
      Subtype.ext (congrArg (fun s : inside v => s.val) e)

end TopologyByExample.ShelahOpenCount

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Products
section _Consolidated_002

/-!
# Counting products of families of open sets

Cardinal product estimates for Shelah, Sh:233, Observation 2.11.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Function
namespace TopologyByExample.ShelahProducts

variable {I : Type} (A : I → Type)

/-- A countably infinite sequence of distinct indices with nondecreasing factor sizes. -/
def Block := {e : ℕ ↪ I // Monotone fun n => #(A (e n))}

/-- The set of indices occupied by a block. -/
def cells (b : Block A) : Set I := range b.val

/-- A family of blocks with disjoint index sets. -/
def Packing (s : Set (Block A)) : Prop := s.Pairwise (fun b c => Disjoint (cells A b) (cells A c))

theorem exists_packing : ∃ s : Set (Block A), Packing A s ∧ (⋃ b ∈ s, cells A b)ᶜ.Finite := by
  classical
  obtain ⟨s,hs⟩ := zorn_subset {s | Packing A s} fun c hc hd => by
    refine ⟨⋃₀ c,?_,fun d hd => subset_sUnion_of_mem hd⟩
    rintro a ⟨t,ht,ha⟩ b ⟨u,hu,hb⟩ hne
    obtain ⟨v,hv,hta,hub⟩ := hd.directedOn _ ht _ hu
    exact hc hv (hta ha) (hub hb) hne
  refine ⟨s,hs.1,?_⟩
  by_contra hinf
  let r := (⋃ b ∈ s, cells A b)ᶜ
  let e := Set.Infinite.natEmbedding r hinf
  obtain ⟨g,hg⟩ := wellQuasiOrdered_le.exists_monotone_subseq fun n => #(A (e n).val)
  let b : Block A := ⟨⟨fun n => (e (g n)).val,
      Subtype.val_injective.comp (e.injective.comp g.injective)⟩,
    fun m n h => hg m n h⟩
  have dis (a : Block A) (ha : a ∈ s) : Disjoint (cells A b) (cells A a) := by
    apply Set.disjoint_left.mpr
    rintro x ⟨n,rfl⟩ hn
    exact (e (g n)).property (mem_iUnion₂.mpr ⟨a,ha,hn⟩)
  have hnew : Packing A (insert b s) := by
    rintro x (rfl|hx) y (rfl|hy) hne
    · exact (hne rfl).elim
    · exact dis y hy
    · exact (dis x hx).symm
    · exact hs.1 hx hy hne
  have hmem : b ∈ s := hs.2 hnew (subset_insert _ _) (mem_insert _ _)
  exact Set.disjoint_left.mp (dis b hmem) (mem_range_self 0) (mem_range_self 0)

/-- If every factor's countable power and the product itself are at most an infinite
cardinal `M`, then so is the countable power of the product. -/
theorem pack_product_power {M : Cardinal} (hi : ℵ₀ ≤ M) (hA : ∀ i, Nonempty (A i))
    (hf : ∀ i, #(A i) ^ ℵ₀ ≤ M) (hp : #(∀ i, A i) ≤ M) :
    (#(∀ i, A i)) ^ ℵ₀ ≤ M := by
  classical
  obtain ⟨s,hs,hr⟩ := exists_packing A
  let r := (⋃ b ∈ s, cells A b)ᶜ
  let d (p : s × ℕ) := p.1.val.val p.2
  have hd : Injective d := by
    rintro ⟨b,i⟩ ⟨c,j⟩ he
    by_cases h : b = c
    · subst c
      exact Prod.ext rfl (b.val.val.injective he)
    · exact (Set.disjoint_left.mp (hs b.property c.property (Subtype.coe_ne_coe.mpr h))
        (mem_range_self i) (show b.val.val i ∈ cells A c.val from ⟨j,he.symm⟩)).elim
  have hrs : ∀ i : I, i ∉ r → ∃ p : s × ℕ, d p = i := by
    intro i hi
    have hh : i ∈ ⋃ b ∈ s, cells A b := by simpa [r] using hi
    obtain ⟨b,hb,n,hn⟩ := mem_iUnion₂.mp hh
    exact ⟨(⟨b,hb⟩,n),hn⟩
  let Q := ∀ p : s × ℕ, A (d p)
  let restr (f : ∀ i, A i) : Q := fun p => f (d p)
  have surj : Surjective restr := by
    intro q
    let extf (i : I) : A i := if h : ∃ p, d p = i then h.choose_spec ▸ q h.choose else (hA i).some
    refine ⟨extf,funext fun p => ?_⟩
    change (if h : ∃ t, d t = d p then h.choose_spec ▸ q h.choose else (hA _).some) = _
    have h : ∃ t, d t = d p := ⟨p,rfl⟩
    simp only [h, dite_true]
    have he := hd h.choose_spec
    grind
  have hQ : #Q ≤ M := (mk_le_of_surjective surj).trans hp
  let emb (b : s) (k j : ℕ) : A (b.val.val j) ↪ A (b.val.val (Nat.pair k j)) :=
    ((le_def _ _).mp (b.val.property (Nat.right_le_pair ..))).some
  let bit (f : ℕ → ∀ i, A i) (b : s) (p : ℕ × ℕ) : A (b.val.val (Nat.pairEquiv p)) :=
    emb b p.1 p.2 (f p.1 (b.val.val p.2))
  let compress (f : ℕ → ∀ i, A i) : Q := fun p =>
    (Equiv.piCongrLeft (fun n => A (p.1.val.val n)) Nat.pairEquiv (bit f p.1)) p.2
  have unpack (f : ℕ → ∀ i, A i) (b : s) (i j : ℕ) :
      compress f (b,Nat.pairEquiv (i,j)) = emb b i j (f i (b.val.val j)) := by
    exact Equiv.piCongrLeft_apply_apply _ _ _ _
  let R := ∀ p : r, ℕ → A p.val
  let enc (f : ℕ → ∀ i, A i) : R × Q := (fun p n => f n p.val, compress f)
  have inj : Injective enc := by
    intro f g hg
    funext n i
    by_cases hm : i ∈ r
    · exact congrArg (fun t : R × Q => t.1 ⟨i,hm⟩ n) hg
    · obtain ⟨⟨b,j⟩,rfl⟩ := hrs i hm
      apply (emb b n j).injective
      exact (unpack f b n j).symm.trans
          ((congrArg (fun t : R × Q => t.2 (b,Nat.pairEquiv (n,j))) hg).trans
        (unpack g b n j))
  have : Finite r := hr.to_subtype
  have hR : #R ≤ M := by
    calc #R = prod (fun p : r => #(ℕ → A p.val)) := mk_pi _
         _ ≤ _ := prod_le_prod _ (fun _ : r => M) fun p => by simpa using hf p.val
         _ = M ^ #r := by simp only [prod_const, lift_eq_id, id_eq]
         _ ≤ M := pow_le hi (lt_aleph0_of_finite _)
  calc
    _ = #(ℕ → ∀ i, A i) := by simp only [mk_pi, prod_const, lift_eq_id, id_eq, mk_eq_aleph0]
    _ ≤ _ := mk_le_of_injective inj
    _ = #R * #Q := by simp only [mk_prod, lift_eq_id, id_eq]
    _ ≤ M * M := by gcongr
    _ = _ := mul_eq_self hi

/-- If both exponents preserve all strictly smaller cardinals below m, an exponent which
pushes m upward already bounds the power of m at the other exponent. -/
theorem cofinal_truncation {m d e : Cardinal.{0}} (hm : ℵ₀ ≤ m) (hbad : m < m ^ d)
    (hd : ∀ c < m, c ^ d ≤ m) (he : ∀ c < m, c ^ e ≤ m) : m ^ e ≤ m ^ d := by
  classical
  let J := m.ord.ToType
  have hJ : #J = m := mk_ord_toType _
  have : NoMaxOrder J := Cardinal.noMaxOrder hm
  have hi (a : J) : #(Iio a) < m :=
    (mk_Iio_lt a (by simp only [mk_toType, card_ord, Ordinal.type_toType, J])).trans_eq hJ
  have hc (a : J) : #(Iic a) < m := by
    obtain ⟨b,hab⟩ := exists_gt a
    exact (mk_le_mk_of_subset (Iic_subset_Iio.mpr hab)).trans_lt (hi _)
  have ex : ∃ f : d.out → J, ∀ a, ∃ n, a < f n := by
    by_contra! h
    have hbnd (f : d.out → J) : ∃ a, ∀ n, f n < a := by
      obtain ⟨a,ha⟩ := h f
      obtain ⟨b,hb⟩ := exists_gt a
      exact ⟨b,fun n => (ha n).trans_lt hb⟩
    choose bound hb using hbnd
    let enc (f : d.out → J) : Σ a : J, d.out → Iio a :=
      ⟨bound f,fun n => ⟨f n,hb f n⟩⟩
    have inj : Injective enc := by
      intro f g e
      funext i
      exact congrArg (fun q : Σ a : J, d.out → Iio a => (q.2 i).val) e
    apply hbad.not_ge
    calc m ^ d = #(d.out → J) := by simp only [mk_pi, hJ, prod_const, lift_eq_id, id_eq, mk_out]
         _ ≤ _ := mk_le_of_injective inj
         _ = _ := mk_sigma _
         _ ≤ _ := sum_le_sum _ (fun _ : J => m) fun a => by simpa using hd _ (hi a)
         _ = m * m := by simp only [sum_const, lift_eq_id, hJ, id_eq]
         _ = m := mul_eq_self hm
  obtain ⟨f,hf⟩ := ex
  let enc (v : e.out → J) (j : d.out) (i : e.out) : Iic (f j) :=
      ⟨min (v i) (f j),show min (v i) (f j) ≤ f j from min_le_right _ _⟩
  have inj : Injective enc := by
    intro a b hab
    funext i
    obtain ⟨j,hj⟩ := hf (max (a i) (b i))
    have ha := (le_max_left ..).trans hj.le
    have hb := (le_max_right ..).trans hj.le
    have hh := congrArg Subtype.val (congrFun (congrFun hab j) i)
    simpa [enc,min_eq_left ha,min_eq_left hb] using hh
  calc m ^ e = #(e.out → J) := by simp [hJ]
       _ ≤ _ := mk_le_of_injective inj
       _ = _ := mk_pi _
       _ ≤ _ := prod_le_prod _ (fun _ : d.out => m) fun j => by simpa using he _ (hc (f j))
       _ = _ := by simp only [prod_const, lift_eq_id, id_eq, mk_out]

/-- The smallest base whose d-th power reaches b. -/
noncomputable def root (b d : Cardinal.{0}) := sInf {c | b ≤ c ^ d}

/-- Basic properties of the least `d`-th root `root b d` of `b` when `b < b ^ d`. -/
theorem root_laws {b d : Cardinal.{0}} (hd : ℵ₀ ≤ d) (hb : b < b ^ d) :
    root b d ≤ b ∧ b ≤ (root b d) ^ d ∧ (root b d) ^ d = b ^ d ∧
    ∀ c < root b d, c ^ d < root b d := by
  let S := {c : Cardinal.{0} | b ≤ c ^ d}
  have h₁ : root b d ≤ b := csInf_le' (s := S) hb.le
  have h₂ : b ≤ root b d ^ d := csInf_mem (s := S) ⟨b,hb.le⟩
  have idemp (c : Cardinal.{0}) : (c ^ d) ^ d = c ^ d := by rw [← power_mul,mul_eq_self hd]
  refine ⟨h₁,h₂,le_antisymm (power_le_power_right h₁)
      ((power_le_power_right h₂).trans_eq (idemp _)),?_⟩
  intro c hc
  by_contra! hh
  apply hc.not_ge
  exact csInf_le' (s := S) (h₂.trans ((power_le_power_right hh).trans_eq (idemp _)))

theorem root_infinite {b d : Cardinal.{0}} (hd : ℵ₀ ≤ d) (h2 : 2 ^ d ≤ b) (hb : b < b ^ d) :
    ℵ₀ ≤ root b d := by
  by_contra! hh
  have hz := (root_laws hd hb).2.2.1
  have hu : (root b d) ^ d ≤ 2 ^ d := by
    calc
      _ ≤ (2 ^ d) ^ d := power_le_power_right (hh.le.trans (hd.trans (cantor d).le))
      _ = _ := by rw [← power_mul,mul_eq_self hd]
  exact hb.not_ge (hz ▸ (hu.trans h2))

theorem root_strict_anti {b d e : Cardinal.{0}} (hd : ℵ₀ ≤ d) (hde : d ≤ e)
    (h2 : 2 ^ e ≤ b) (hb : b < b ^ d) (hh : b ^ d < b ^ e) : root b e < root b d := by
  obtain ⟨hd₁,hd₂,hd₃,hd₄⟩ := root_laws hd hb
  obtain ⟨_,_,he₃,he₄⟩ := root_laws (hd.trans hde) (hb.trans hh)
  have hm := root_infinite (hd.trans hde) h2 (hb.trans hh)
  have hmd := root_infinite hd ((power_le_power_left two_ne_zero hde).trans h2) hb
  apply lt_of_le_of_ne
  · exact csInf_le' (s := {c : Cardinal.{0} | b ≤ c ^ e})
      (hd₂.trans (power_le_power_left (aleph0_pos.trans_le hmd).ne' hde))
  · intro heq
    rw [heq] at he₃ he₄ hm
    have hbad : root b d < root b d ^ d := hd₁.trans_lt (hb.trans_eq hd₃.symm)
    exact hh.not_ge (he₃.symm ▸ (hd₃ ▸ cofinal_truncation hm hbad
        (fun c hc => (hd₄ c hc).le) (fun c hc => (he₄ c hc).le)))

theorem finitely_many_powers (b : Cardinal.{0}) :
    {v : Cardinal.{0} | ∃ d, ℵ₀ ≤ d ∧ 2 ^ d ≤ b ∧ b < v ∧ v = b ^ d}.Finite := by
  classical
  by_contra hi
  let S := {v : Cardinal.{0} | ∃ d, ℵ₀ ≤ d ∧ 2 ^ d ≤ b ∧ b < v ∧ v = b ^ d}
  let a := Set.Infinite.natEmbedding S hi
  choose d hd h2 hlt heq using fun n : ℕ => (a n).property
  obtain ⟨g,hg⟩ := wellQuasiOrdered_le.exists_monotone_subseq d
  have hnz : b ≠ 0 := ((cantor (d 0)).trans_le (h2 0)).ne_bot
  have des : StrictAnti (fun n => root b (d (g n))) := by
    intro i j hij
    have hmono := hg _ _ hij.le
    have hneq : b ^ d (g i) ≠ b ^ d (g j) := by
      rw [← heq,← heq]
      exact fun eq => hij.ne (g.injective (a.injective (Subtype.ext eq)))
    exact root_strict_anti (hd _) hmono (h2 _) ((hlt _).trans_eq (heq _))
      (lt_of_le_of_ne (power_le_power_left hnz hmono) hneq)
  exact not_strictAnti_of_wellFoundedLT _ des

/-- Distinct representatives when every candidate set has cardinality at least
that of the entire index set. The well-order is chosen with small initial segments. -/
theorem many_representatives {J K : Type} (S : J → Set K) (hS : ∀ j, #J ≤ #(S j)) :
    ∃ f : J ↪ K, ∀ j, f j ∈ S j := by
  classical
  obtain ⟨_,_,ho⟩ := exists_ord_eq_type_lt J
  have fresh (j : J) (g : ∀ t : J, t < j → K) :
      ∃ k ∈ S j, k ∉ range (fun t : Iio j => g t.val t.property) := by
    by_contra! h
    exact (mk_Iio_lt j ho).not_ge ((hS j).trans ((mk_le_mk_of_subset h).trans mk_range_le))
  let step (j : J) (g : ∀ t : J, t < j → K) := (fresh j g).choose
  let f := wellFounded_lt.fix step
  have fg (j : J) : f j = step j (fun t _ => f t) := WellFounded.fix_eq _ _ j
  have diff {j k : J} (hjk : j < k) : f k ≠ f j := by
    intro he
    have h := (fresh k (fun t _ => f t)).choose_spec.2
    exact h ⟨⟨j,hjk⟩,(fg k).symm.trans he |>.symm⟩
  refine ⟨⟨f,fun {a b} he => ?_⟩,
      fun j => by change f j ∈ S j; rw [fg j]; exact (fresh j (fun t _ => f t)).choose_spec.1⟩
  rcases lt_trichotomy a b with h|h|h
  · exact (diff h he.symm).elim
  · exact h
  · exact (diff h he).elim

/-- A partial dependent tuple may be extended by choices on every unused index. -/
theorem cardinal_restrict {J K : Type} (V : K → Type) (hV : ∀ k, Nonempty (V k)) (e : J ↪ K) :
    #(∀ j, V (e j)) ≤ #(∀ k, V k) := by
  classical
  let res (f : ∀ k, V k) (j : J) := f (e j)
  apply mk_le_of_surjective (f := res)
  intro q
  let extf (i : K) : V i := if h : ∃ p, e p = i then h.choose_spec ▸ q h.choose else (hV i).some
  refine ⟨extf,funext fun p => ?_⟩
  change (if h : ∃ t, e t = e p then h.choose_spec ▸ q h.choose else (hV _).some) = _
  have h : ∃ t, e t = e p := ⟨p,rfl⟩
  simp only [h,dite_true]
  have he := e.injective h.choose_spec
  grind

/-- If a product exceeds a uniform infinite bound for its factors, its value is
a pure power of the bound. The exponent needs at most as many coordinates as the product. -/
theorem product_is_power {b : Cardinal.{0}} (hb : ℵ₀ ≤ b) (hA : ∀ i, Nonempty (A i))
    (ha : ∀ i, #(A i) ≤ b) (hbig : b < #(∀ i, A i)) :
    ∃ d, ℵ₀ ≤ d ∧ d ≤ #I ∧ #(∀ i, A i) = b ^ d := by
  classical
  let P := #(∀ i, A i)
  let val (s : Set I) := #(∀ i : s, A i.val)
  let ht (s : Set I) := ⨆ i : s, Order.succ #(A i.val)
  have upper (s : Set I) : val s ≤ P := cardinal_restrict A hA (Embedding.subtype _)
  let V := {s : Set I | val s = P}
  have hv : (univ : Set I) ∈ V := by
    exact mk_congr (Equiv.piCongrLeft A (Equiv.Set.univ I))
  let sizes := (fun s : Set I => #s) '' V
  let m := sInf sizes
  obtain ⟨s₀,hs₀,hm₀⟩ := csInf_mem (s := sizes) ⟨_,_,hv,rfl⟩
  let ranks := ht '' {s : Set I | s ∈ V ∧ #s = m}
  obtain ⟨J,⟨hval,hcard⟩,hlo⟩ := csInf_mem (s := ranks) ⟨_,_,⟨hs₀,hm₀⟩,rfl⟩
  have hmin {s : Set I} (h : val s = P) : m ≤ #s := csInf_le' (s := sizes) ⟨s,h,rfl⟩
  have hht {s : Set I} (h : val s = P) (hc : #s = m) : ht J ≤ ht s :=
    hlo.trans_le (csInf_le' (s := ranks) ⟨s,⟨h,hc⟩,rfl⟩)
  change val J = P at hval
  have hbound : P ≤ b ^ #J := by
    calc P = val J := hval.symm
         _ = _ := mk_pi _
         _ ≤ _ := prod_le_prod _ (fun _ : J => b) fun j => ha j.val
         _ = _ := by simp only [prod_const, lift_eq_id, id_eq]
  have hJ : ℵ₀ ≤ #J := by
    by_contra! h
    exact hbig.not_ge (hbound.trans (pow_le hb h))
  have htail (i : J) : #J ≤ #({k : I | k ∈ J ∧ #(A i.val) ≤ #(A k)} : Set I) := by
    let H := {k : I | k ∈ J ∧ #(A i.val) ≤ #(A k)}
    let L := {k : I | k ∈ J ∧ #(A k) < #(A i.val)}
    have hHL : val J ≤ val H * val L := by
      let enc (f : ∀ j : J, A j.val) :
          (∀ j : H, A j.val) × (∀ j : L, A j.val) :=
        (fun p => f ⟨p.val,p.property.1⟩,fun p => f ⟨p.val,p.property.1⟩)
      have hinj : Injective enc := by
        intro f g e
        funext j
        by_cases hh : #(A i.val) ≤ #(A j.val)
        · exact congrArg (fun q : (∀ j : H, A j.val) × (∀ j : L, A j.val) =>
            q.1 ⟨j.val,j.property,hh⟩) e
        · exact congrArg (fun q : (∀ j : H, A j.val) × (∀ j : L, A j.val) =>
            q.2 ⟨j.val,j.property,lt_of_not_ge hh⟩) e
      exact (mk_le_of_injective hinj).trans_eq (by simp [val])
    by_contra! h
    have hH : val H < P := lt_of_le_of_ne (upper _) (fun he => h.not_ge (hcard.trans_le (hmin he)))
    have hL : val L = P := by
      apply le_antisymm (upper _)
      by_contra! hsm
      exact (mul_lt_of_lt (hb.trans hbig.le) hH hsm).not_ge (hval.symm.trans_le hHL)
    have hcl : #L = m := le_antisymm
        ((mk_le_mk_of_subset (show L ⊆ J from fun _ k => k.1)).trans_eq hcard)
      (hmin hL)
    have hsup : ht L ≤ #(A i.val) := ciSup_le' fun j => Order.succ_le_of_lt j.property.2
    have hlti : #(A i.val) < ht J := (Order.lt_succ _).trans_le (le_ciSup bddAbove_of_small i)
    exact hlti.not_ge ((hht hL hcl).trans hsup)
  let W (p : J × J) := {k : I | k ∈ J ∧ #(A p.2.val) ≤ #(A k)}
  obtain ⟨e,he⟩ := many_representatives W fun p => by
    simpa only [mk_prod, lift_eq_id, id_eq, mul_eq_self hJ, W] using htail p.2
  let emb (q : J × J) : A q.2.val ↪ A (e q) := ((le_def _ _).mp (he q).2).some
  let enc (f : J → ∀ j : J, A j.val) (q : J × J) : A (e q) := emb q (f q.1 q.2)
  have hinj : Injective enc := by
    intro f g h
    funext i j
    exact (emb (i,j)).injective (congrFun h (i,j))
  have hfix : P ^ #J ≤ P := by
    calc P ^ #J = #(J → ∀ j : J, A j.val) := by simp only [← hval, mk_pi, prod_const, lift_eq_id,
        id_eq, val]
         _ ≤ _ := mk_le_of_injective hinj
         _ ≤ _ := cardinal_restrict A hA e
  exact ⟨#J,hJ,mk_set_le _,le_antisymm hbound ((power_le_power_right hbig.le).trans hfix)⟩

end TopologyByExample.ShelahProducts

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Fibers
section _Consolidated_003

/-!
# Classifying open sets by a family of basic neighborhoods

Shelah, Sh:233, Definitions 2.7–2.8 and Facts 2.9–2.10.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Cardinal
namespace TopologyByExample.ShelahOpenFibers

/-- The type of open subsets of the space. -/
abbrev O (X : Type) [TopologicalSpace X] := {s : Set X // IsOpen s}

variable {X : Type} [TopologicalSpace X]

/-- None of the chosen basis sets lies inside u, but every pairwise overlap does. -/
def Good (B : Set (O X)) (u : O X) (T : Set (O X)) : Prop :=
  T ⊆ B ∧ (∀ v ∈ T, ¬ v.val ⊆ u.val) ∧ T.Pairwise fun a b => a.val ∩ b.val ⊆ u.val

theorem exists_max_good (B : Set (O X)) (u : O X) :
    ∃ T, Maximal (Good B u) T := by
  apply zorn_subset {T | Good B u T}
  intro c hc hchain
  refine ⟨⋃₀ c,⟨?_,?_,?_⟩,fun T hT => subset_sUnion_of_mem hT⟩
  · rintro v ⟨T,hTc,hv⟩
    exact (hc hTc).1 hv
  · rintro v ⟨T,hTc,hv⟩
    exact (hc hTc).2.1 _ hv
  · rintro a ⟨T,hT,ha⟩ b ⟨S,hS,hb⟩ hne
    obtain ⟨R,hR,hTR,hSR⟩ := hchain.directedOn _ hT _ hS
    exact (hc hR).2.2 (hTR ha) (hSR hb) hne

/-- Every basic member compatible with all the chosen overlaps already lies in the open set. -/
def Saturated (B : Set (O X)) (u : O X) (T : Set (O X)) : Prop :=
  ∀ b ∈ B, (∀ v ∈ T, b.val ∩ v.val ⊆ u.val) → b.val ⊆ u.val

theorem maximal_iff_sat {B : Set (O X)} {u : O X} {T : Set (O X)} :
    Maximal (Good B u) T ↔ Good B u T ∧ Saturated B u T := by
  classical
  constructor
  · intro hm
    refine ⟨hm.1,?_⟩
    intro b hb hover
    by_contra hn
    have hnew : b ∉ T := fun ht => hn (by simpa using hover b ht)
    have hg : Good B u (insert b T) := by
      refine ⟨insert_subset hb hm.1.1,?_,?_⟩
      · rintro v (rfl|hv)
        · exact hn
        · exact hm.1.2.1 _ hv
      · rintro v (rfl|hv) w (rfl|hw) hne
        · exact (hne rfl).elim
        · exact hover w hw
        · rw [inter_comm]; exact hover v hv
        · exact hm.1.2.2 hv hw hne
    exact hnew ((hm.2 hg (subset_insert _ _)) (mem_insert _ _))
  · rintro ⟨hg,hs⟩
    refine ⟨hg,?_⟩
    intro T' hg' hsub b hb
    by_contra hn
    apply hg'.2.1 b hb
    apply hs b (hg'.1 hb)
    intro v hv
    exact hg'.2.2 hb (hsub hv) (fun he => hn (he ▸ hv))

/-- Open choices inside v which include all overlaps and omit some point of v. -/
def Piece (T : Set (O X)) (v : T) :=
  {s : O X // s.val ⊆ v.val.val ∧ ¬ v.val.val ⊆ s.val ∧
    ∀ w : T, w ≠ v → w.val.val ∩ v.val.val ⊆ s.val}

/-- The open sets that have this same maximal family. -/
def fiber (B T : Set (O X)) := {u : O X // Maximal (Good B u) T}

/-- The portion of an open set inside a chosen basic neighborhood. -/
def traces (B T : Set (O X)) (u : fiber B T) (v : T) : Piece T v :=
  ⟨⟨v.val.val ∩ u.val.val, v.val.property.inter u.val.property⟩,inter_subset_left,
    fun h => u.property.1.2.1 _ v.property (fun _ hx => (h hx).2),
    fun w hne _ hx => ⟨hx.2,u.property.1.2.2 w.property v.property (Subtype.coe_ne_coe.mpr hne) hx⟩⟩

/-- The largest open set consistent with a given tuple of local traces. -/
def reconstruct (T : Set (O X)) (j : ∀ v : T, Piece T v) : O X :=
  ⟨⋃ (b : {a : O X // ∀ v : T, a.val ∩ v.val.val ⊆ (j v).val.val}),b.val.val,
    isOpen_iUnion (fun b => b.val.property)⟩

theorem trace_reconstruct (T : Set (O X)) (j : ∀ v : T, Piece T v) (v : T) :
    v.val.val ∩ (reconstruct T j).val = (j v).val.val := by
  ext x
  constructor
  · rintro ⟨hv,hu⟩
    obtain ⟨b,hb⟩ := mem_iUnion.mp hu
    exact b.property _ ⟨hb,hv⟩
  · intro hj
    refine ⟨(j v).property.1 hj,mem_iUnion.mpr ⟨⟨(j v).val,?_⟩,hj⟩⟩
    intro w
    by_cases he : v = w
    · subst w; exact inter_subset_left
    · intro z hz
      exact (j w).property.2.2 _ he ⟨(j v).property.1 hz.1,hz.2⟩

theorem good_discrete {B T : Set (O X)} {u : O X} (h : Good B u T) :
    ∃ f : T → X, Injective f ∧ IsDiscrete (range f) := by
  classical
  have ex (v : T) : ∃ x, x ∈ v.val.val ∧ x ∉ u.val := Set.not_subset.mp (h.2.1 _ v.property)
  choose f hf using ex
  have iso (v w : T) (hvw : f w ∈ v.val.val) : w = v := by
    by_contra hn
    exact (hf w).2 (h.2.2 w.property v.property (Subtype.coe_ne_coe.mpr hn) ⟨(hf w).1,hvw⟩)
  refine ⟨f,fun v w e => iso w v (e ▸ (hf w).1),?_⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro x ⟨v,rfl⟩
  refine ⟨v.val.val,v.val.property,?_⟩
  ext z
  constructor
  · rintro ⟨hz,w,rfl⟩
    exact congrArg f (iso v w hz)
  · rintro rfl
    exact ⟨(hf v).1,mem_range_self v⟩

/-- The families that occur as maximal families for some open set. -/
abbrev admissible (B : Set (O X)) := {T : Set (O X) // ∃ u : O X, Maximal (Good B u) T}

/-- Every neighborhood of a point outside the exceptional set contains a basic neighborhood. -/
def RefinesOff (B : Set (O X)) (P : Set X) : Prop :=
  ∀ (u : O X) x, x ∉ P → x ∈ u.val → ∃ b ∈ B, x ∈ b.val ∧ b.val ⊆ u.val

theorem partial_fiber_bound {B T : Set (O X)} {P : Set X} (hb : RefinesOff B P) :
    #(fiber B T) ≤ #(Set P) * prod (fun v : T => #(Piece T v)) := by
  let enc (u : fiber B T) : Set P × (∀ v : T, Piece T v) :=
    (Subtype.val ⁻¹' u.val.val,traces B T u)
  have inj : Injective enc := by
    intro u w he
    apply Subtype.ext
    apply Subtype.ext
    have sub (u w : fiber B T) (h : enc u = enc w) : u.val.val ⊆ w.val.val := by
      intro x hx
      by_cases hp : x ∈ P
      · exact (show (⟨x,hp⟩ : P) ∈ (enc w).1 from h ▸ (show _ ∈ (enc u).1 from hx))
      · obtain ⟨a,ha,hxa,haw⟩ := hb _ _ hp hx
        apply (maximal_iff_sat.mp w.property).2 a ha _ hxa
        intro v hv y hy
        let b : T := ⟨v,hv⟩
        have hh := congrArg (fun p : Set P × (∀ v : T, Piece T v) => y ∈ (p.2 b).val.val) h
        exact (show y ∈ (traces B T w b).val.val from (Eq.to_iff hh).mp ⟨hy.2,haw hy.1⟩).2
    exact Subset.antisymm (sub u w he) (sub w u he.symm)
  exact (mk_le_of_injective inj).trans_eq (by simp only [mk_prod, lift_eq_id, mk_set, id_eq, mk_pi])

theorem piece_product_le_open (B : Set (O X)) (T : admissible B) :
    prod (fun v : T.val => #(Piece T.val v)) ≤ #{U : Set X | IsOpen U} := by
  rw [← mk_pi]
  apply mk_le_of_injective (f := reconstruct T.val)
  intro a b h
  funext v
  apply Subtype.ext
  apply Subtype.ext
  rw [← trace_reconstruct T.val a v,h,trace_reconstruct]

/-- The number of open sets is at most the sum, over admissible families `T`, of
`2 ^ #P` times the product of the pieces of `T`. -/
theorem count_le_partial_sum (B : Set (O X)) (P : Set X) (hb : RefinesOff B P) :
    #{U : Set X | IsOpen U} ≤ sum (fun T : admissible B =>
      #(Set P) * prod (fun v : T.val => #(Piece T.val v))) := by
  classical
  choose t ht using exists_max_good B
  let enc (u : O X) : Σ T : admissible B, fiber B T.val :=
    ⟨⟨t u,u,ht u⟩,u,ht u⟩
  have inj : Injective enc := fun _ _ h =>
      congrArg (fun q : Σ T : admissible B, fiber B T.val => q.2.val) h
  calc
    _ ≤ _ := mk_le_of_injective inj
    _ = _ := mk_sigma _
    _ ≤ _ := sum_le_sum _ _ fun _ => partial_fiber_bound hb

end TopologyByExample.ShelahOpenFibers

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Reduction
section _Consolidated_004

/-!
# Reducing the count of open sets to powers of the weight

The local decomposition of open sets in Shelah, Sh:233, §2.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Cardinal Set Function TopologicalSpace
open TopologyByExample.Cardinals
namespace TopologyByExample.ShelahReduction

variable {X : Type} [TopologicalSpace X]

/-- Count a family of sets by its realized cardinalities and a listing at each cardinality.
The uniform bound on the powers only needs to cover sizes actually occurring. -/
theorem family_bound {E K : Type} (sets : E → Set K) (hinj : Injective sets) {w H : Cardinal}
    (hw : ℵ₀ ≤ w) (hk : #K ≤ w) (hwH : w ≤ H)
    (hpower : ∀ e, w ^ #(sets e) ≤ H) : #E ≤ H := by
  classical
  let W := (Order.succ w.ord).ToType
  have hW : #W = w := by simp only [Order.succ_eq_add_one, mk_toType, Ordinal.card_add, card_ord,
      Ordinal.card_one, add_one_eq hw, W]
  let key (e : E) : W := Ordinal.ToType.mk ⟨(#(sets e)).ord,
    Order.lt_succ_of_le (ord_le_ord.mpr ((mk_set_le _).trans hk))⟩
  let R := range key
  let rep (r : R) : E := r.property.choose
  have hrep (r : R) : key (rep r) = r.val := r.property.choose_spec
  let idx (e : E) : R := ⟨key e,mem_range_self e⟩
  have heq (e : E) : #(sets (rep (idx e))) = #(sets e) := by
    have he := Ordinal.ToType.mk.injective (hrep (idx e))
    exact Cardinal.ord_inj.mp (congrArg Subtype.val he)
  let eqv (e : E) : sets (rep (idx e)) ≃ sets e := (Cardinal.eq.mp (heq e)).some
  let tag (e : E) : Σ r : R, sets (rep r) → K :=
    ⟨idx e,fun i => (eqv e i).val⟩
  have hdecode (e : E) : range (tag e).2 = sets e := by
    ext i
    constructor
    · rintro ⟨j,rfl⟩; exact (eqv e j).property
    · intro hi
      exact ⟨(eqv e).symm ⟨i,hi⟩,congrArg Subtype.val ((eqv e).apply_symm_apply _)⟩
  have ht : Injective tag := by
    intro a b he
    apply hinj
    rw [← hdecode a,← hdecode b]
    exact congrArg (fun t : Σ r : R, sets (rep r) → K => range t.2) he
  calc
    _ ≤ _ := mk_le_of_injective ht
    _ = _ := mk_sigma _
    _ ≤ _ := sum_le_sum _ (fun _ : R => H) fun r => by
      simp only [mk_arrow,lift_id]
      exact (power_le_power_right hk).trans (hpower (rep r))
    _ = #R * H := by simp only [sum_const, lift_eq_id, id_eq]
    _ ≤ H * H := by gcongr; exact (mk_set_le _).trans (hW.le.trans hwH)
    _ = _ := mul_eq_self (hw.trans hwH)

/-- Supremum of the powers of the weight indexed by cardinalities of discrete subspaces. -/
noncomputable def discretePowers (X : Type) [TopologicalSpace X] :=
  ⨆ D : {s : Set X // IsDiscrete s}, (weight X) ^ #D.val

/-- The weight is at most the supremum of its powers over discrete subspaces. -/
theorem weight_le_discretePowers [Nonempty X] : weight X ≤ discretePowers X := by
  let x : X := Classical.choice inferInstance
  let D : {s : Set X // IsDiscrete s} := ⟨{x},isDiscrete_iff_discreteTopology.mpr inferInstance⟩
  apply le_ciSup_of_le bddAbove_of_small D
  simp only [mk_fintype, Fintype.card_unique, Nat.cast_one, power_one, Std.le_refl, D]

theorem adapt_basis {κ : Cardinal} :
    ∃ B : Set (ShelahOpenFibers.O X), #B ≤ weight X ∧
        ShelahOpenFibers.RefinesOff B (ShelahOpenCount.largePoints (X := X) κ) ∧
      ∀ b ∈ B, #(ShelahOpenCount.inside b) ≤ κ := by
  obtain ⟨base,hbase,hcard⟩ := exists_basis_mk_le_weight X
  let B := {b : ShelahOpenFibers.O X | b.val ∈ base ∧ #(ShelahOpenCount.inside b) ≤ κ}
  have hbcard : #B ≤ weight X := by
    let forget (b : B) : base := ⟨b.val.val,b.property.1⟩
    exact (mk_le_of_injective (f := forget) fun _ _ he =>
      Subtype.ext (Subtype.ext (congrArg (fun t : base => t.val) he))).trans hcard
  refine ⟨B,hbcard,?_,fun _ h => h.2⟩
  intro u x hx hu
  change ¬ ∀ v : ShelahOpenCount.O X, x ∈ v.val → κ ≤ #(ShelahOpenCount.inside v) at hx
  push Not at hx
  obtain ⟨v,hv,hc⟩ := hx
  obtain ⟨w,hw,hwx,hsub⟩ := hbase.exists_subset_of_mem_open
      (show x ∈ u.val ∩ v.val from ⟨hu,hv⟩) (u.property.inter v.property)
  let a : ShelahOpenFibers.O X := ⟨w,hbase.isOpen hw⟩
  exact ⟨a,⟨hw,(ShelahOpenCount.inside_mono (u := a) (v := v)
      (hsub.trans inter_subset_right)).trans hc.le⟩,
    hwx,hsub.trans inter_subset_left⟩

theorem admissible_bound [Nonempty X] {B : Set (ShelahOpenFibers.O X)} (hc : #B ≤ weight X) :
    #(ShelahOpenFibers.admissible B) ≤ discretePowers X := by
  let sub (T : ShelahOpenFibers.admissible B) : Set B := {b | b.val ∈ T.val}
  have hsub (T : ShelahOpenFibers.admissible B) : #(sub T) = #T.val := by
    have ht := T.property.choose_spec.1.1
    exact mk_congr { toFun := fun i => ⟨i.val.val,i.property⟩
                     invFun := fun i => ⟨⟨i.val,ht i.property⟩,i.property⟩
                     left_inv := fun _ => rfl
                     right_inv := fun _ => rfl }
  have inj : Injective sub := by
    intro a b he
    apply Subtype.ext
    ext x
    by_cases hx : x ∈ B
    · exact Eq.to_iff (congrArg (fun t : Set B => (⟨x,hx⟩ : B) ∈ t) he)
    · exact iff_of_false (fun ha => hx (a.property.choose_spec.1.1 ha))
                         (fun hb => hx (b.property.choose_spec.1.1 hb))
  apply family_bound sub inj (aleph0_le_weight _) hc weight_le_discretePowers
  intro T
  obtain ⟨f,hi,hd⟩ := ShelahOpenFibers.good_discrete T.property.choose_spec.1
  rw [hsub,← mk_range_eq f hi]
  exact le_ciSup bddAbove_of_small (⟨range f,hd⟩ : {s : Set X // IsDiscrete s})

theorem weight_power_admissible {B : Set (ShelahOpenFibers.O X)}
    (T : ShelahOpenFibers.admissible B) :
    (weight X) ^ #T.val ≤ discretePowers X := by
  obtain ⟨f,hi,hd⟩ := ShelahOpenFibers.good_discrete T.property.choose_spec.1
  rw [← mk_range_eq f hi]
  exact le_ciSup bddAbove_of_small (⟨range f,hd⟩ : {s : Set X // IsDiscrete s})

/-- The compact open-set count equation follows once countable sequences of the
weight powers indexed by discrete-subspace sizes stay below the open-set count. -/
theorem of_discrete_powers (X : Type) [TopologicalSpace X] [T2Space X] [CompactSpace X] [Infinite X]
    (hyp : (discretePowers X) ^ ℵ₀ ≤ #{U : Set X | IsOpen U}) :
    (#{U : Set X | IsOpen U}) ^ ℵ₀ = #{U : Set X | IsOpen U} := by
  classical
  apply le_antisymm _ (self_le_power _ one_le_aleph0)
  by_contra! hbad
  let M := #{U : Set X | IsOpen U}
  obtain ⟨A,ha,hm,hb,hs⟩ := ShelahOpenCount.critical_sequence
      (ShelahOpenCount.continuum_bound X) hbad
  have : ∀ n, Nonempty (A n) := ha
  let L := ⨆ n, #(A n)
  have ltL {v : Cardinal} (hv : v ^ ℵ₀ ≤ M) : v < L := by
    by_contra! h
    exact hs.not_ge ((power_le_power_right h).trans hv)
  have hLM : L ≤ M := ciSup_le fun n => (self_le_power _ one_le_aleph0).trans (hb n).2
  obtain ⟨n,hfinite⟩ := ShelahOpenCount.finite_locus_at_some_stage A hm hs
  let κ := #(A n)
  let P := ShelahOpenCount.largePoints (X := X) κ
  have : Finite P := hfinite.to_subtype
  let b := max κ (discretePowers X)
  have hωκ : ℵ₀ ≤ κ := (hb n).1
  have hκM : κ ^ ℵ₀ ≤ M := (hb n).2
  have hbL : b < L := max_lt (ltL hκM) (ltL hyp)
  have hωL : ℵ₀ < L := (hωκ.trans (le_max_left ..)).trans_lt hbL
  have hωM := hωL.le.trans hLM
  obtain ⟨B,hB,hbase,hsmall⟩ := adapt_basis (X := X) (κ := κ)
  let Adm := ShelahOpenFibers.admissible B
  let piece (T : Adm) (v : T.val) := ShelahOpenFibers.Piece T.val v
  let Q (T : Adm) := #(∀ v : T.val, piece T v)
  have hnon (T : Adm) (v : T.val) : Nonempty (piece T v) :=
    ⟨ShelahOpenFibers.traces _ _ ⟨T.property.choose,T.property.choose_spec⟩ v⟩
  have hpart (T : Adm) (v : T.val) : #(piece T v) ≤ κ := by
    let enc (a : piece T v) : ShelahOpenCount.inside v.val := ⟨a.val,a.property.1⟩
    exact (mk_le_of_injective (f := enc) (fun _ _ h => Subtype.ext
      (congrArg (fun q : ShelahOpenCount.inside v.val => q.val) h))).trans
      (hsmall _ (T.property.choose_spec.1.1 v.property))
  have hQ (T : Adm) : Q T ≤ M := (mk_pi _).le.trans (ShelahOpenFibers.piece_product_le_open B T)
  have hQL (T : Adm) : Q T < L := ltL (ShelahProducts.pack_product_power (piece T) hωM (hnon T)
    (fun v => (power_le_power_right (hpart T v)).trans hκM) (hQ T))
  let V := {v : Cardinal.{0} | b < v ∧ ∃ T : Adm, Q T = v}
  have hVfinite : V.Finite := by
    apply (ShelahProducts.finitely_many_powers b).subset
    rintro v ⟨hv,T,rfl⟩
    obtain ⟨d,hd,hdT,he⟩ := ShelahProducts.product_is_power (piece T) (hωκ.trans (le_max_left ..))
      (hnon T) (fun v => (hpart T v).trans (le_max_left ..)) hv
    have h2 : 2 ^ #T.val ≤ b := (power_le_power_right
        ((natCast_lt_aleph0 (n := 2)).le.trans (aleph0_le_weight X))).trans
      ((weight_power_admissible T).trans (le_max_right ..))
    exact ⟨d,hd,(power_le_power_left two_ne_zero hdT).trans h2,hv,he⟩
  let F := hVfinite.toFinset
  let U := max b (F.sup id)
  have hUL : U < L := max_lt hbL ((Finset.sup_lt_iff (bot_le.trans_lt hωL)).mpr fun v hv => by
    obtain ⟨_,T,rfl⟩ : v ∈ V := hVfinite.mem_toFinset.mp hv
    exact hQL T)
  have hQU (T : Adm) : Q T ≤ U := by
    by_cases h : Q T ≤ b
    · exact h.trans (le_max_left ..)
    · exact (Finset.le_sup (s := F) (f := id) (show Q T ∈ F from
        hVfinite.mem_toFinset.mpr ⟨lt_of_not_ge h,T,rfl⟩)).trans (le_max_right ..)
  have hAL : #Adm < L := (admissible_bound hB).trans_lt (ltL hyp)
  have hP : #(Set P) ≤ ℵ₀ := mk_le_aleph0
  have hup : M ≤ #Adm * (#(Set P) * U) := by
    calc M ≤ _ := ShelahOpenFibers.count_le_partial_sum B P hbase
         _ ≤ _ := sum_le_sum _ (fun _ : Adm => #(Set P) * U) fun T => by
           apply mul_le_mul le_rfl _ zero_le zero_le
           exact (mk_pi _).symm.le.trans (hQU T)
         _ = _ := by simp only [mk_set, sum_const, lift_eq_id, id_eq]
  exact (mul_lt_of_lt hωL.le hAL (mul_lt_of_lt hωL.le (hP.trans_lt hωL) hUL)).not_ge (hLM.trans hup)

end TopologyByExample.ShelahReduction

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Directed
section _Consolidated_005

/-!
# A discrete set dominating countably many discrete cardinalities

The compact Hausdorff case of Juhász’s Theorem 4.3(b) in
*Cardinal functions in topology: ten years later*.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Function
namespace TopologyByExample.ShelahDirected
variable {X : Type} [TopologicalSpace X]

/-- A discrete subspace, recorded as a subset together with its discreteness proof. -/
abbrev DSet (X : Type) [TopologicalSpace X] := {s : Set X // IsDiscrete s}

/-- A single discrete size majorizes every size in any countable family of discrete subspaces. -/
def CountablyDirected (X : Type) [TopologicalSpace X] : Prop :=
  ∀ D : ℕ → DSet X, ∃ E : DSet X, ∀ n, #(D n).val ≤ #E.val

/-- Only the singular case with an explicit countable sequence of regular cardinals is needed. -/
def FreeSetSequence : Prop := ∀ (Z : Type) (F : Z → Set Z) (κ : Cardinal.{0}), ℵ₀ ≤ κ →
  (∀ z, #(F z) ≤ κ) → Order.succ κ < #Z →
  ∀ r : ℕ → Cardinal.{0}, StrictMono r → (∀ n, Cardinal.IsRegular (r n)) →
  (∀ n, κ < r n ∧ r n < #Z) → (⨆ n, r n) = #Z →
  ∃ E : Set Z, #E = #Z ∧ ∀ x ∈ E, ∀ y ∈ E, x ≠ y → y ∉ F x

theorem open_disjoint_union {I : Type} (U : I → ShelahOpenCount.O X)
    (hd : Pairwise (fun i j => Disjoint (U i).val (U j).val)) (D : I → DSet X)
    (hsub : ∀ i, (D i).val ⊆ (U i).val) : IsDiscrete (⋃ i, (D i).val) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  obtain ⟨i,hi⟩ := mem_iUnion.mp hx
  obtain ⟨V,hV,hint⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (D i).property _ hi
  refine ⟨V ∩ (U i).val,hV.inter (U i).property,?_⟩
  ext y
  constructor
  · rintro ⟨⟨hy,hu⟩,hh⟩
    obtain ⟨j,hj⟩ := mem_iUnion.mp hh
    by_cases he : i = j
    · subst j
      exact (show y ∈ V ∩ (D i).val from ⟨hy,hj⟩) |> (fun h => hint ▸ h)
    · exact (Set.disjoint_left.mp (hd he) hu (hsub j hj)).elim
  · intro hy
    obtain rfl : y = x := hy
    have hv : y ∈ V ∩ (D i).val := hint ▸ mem_singleton y
    exact ⟨⟨hv.1,hsub i hi⟩,hx⟩

theorem countable_discrete [Infinite X] [T2Space X] : ∃ D : DSet X, ℵ₀ ≤ #D.val := by
  obtain ⟨U,hi,ho,hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint X
  choose x hx using fun n => (hi n).nonempty
  let D (n : ℕ) : DSet X := ⟨{x n},isDiscrete_iff_discreteTopology.mpr inferInstance⟩
  have hh := open_disjoint_union (fun n => ⟨U n,ho n⟩) hd D fun n => singleton_subset_iff.mpr (hx n)
  have hinj : Injective x := by
    intro i j e
    by_contra hn
    exact Set.disjoint_left.mp (hd hn) (hx i) (e ▸ hx j)
  refine ⟨⟨_,hh⟩,?_⟩
  change ℵ₀ ≤ #(⋃ n, ({x n} : Set X))
  simp only [iUnion_singleton_eq_range, mk_range_eq x hinj, mk_eq_aleph0, Std.le_refl]

theorem discrete_subset {s t : Set X} (hs : IsDiscrete s) (ht : t ⊆ s) : IsDiscrete t := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  obtain ⟨v,hv,hh⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hs _ (ht hx)
  refine ⟨v,hv,?_⟩
  ext y
  constructor
  · rintro ⟨hy,hy'⟩
    exact (show y ∈ v ∩ s from ⟨hy,ht hy'⟩) |> (fun h => hh ▸ h)
  · intro hy
    obtain rfl : y = x := hy
    exact ⟨(show y ∈ v ∩ s from hh ▸ mem_singleton _).1,hx⟩

/-- Given the countable-cofinality case of the free-set theorem, in an infinite compact
Hausdorff space every countable family of discrete subspaces is dominated in size by a
single discrete subspace. -/
theorem directed_of_free_set_sequence [Infinite X] [T2Space X] [CompactSpace X]
    (hfree : FreeSetSequence) : CountablyDirected X := by
  classical
  intro D
  by_contra hnobound
  have hbad (E : DSet X) : ∃ n, #E.val < #(D n).val := by
    by_contra! h
    exact hnobound ⟨E,h⟩
  obtain ⟨D₀,h₀⟩ := countable_discrete (X := X)
  let best (v w : DSet X) := if #v.val ≤ #w.val then w else v
  have first (v w : DSet X) : #v.val ≤ #(best v w).val := by
    dsimp [best]; split <;> first | assumption | exact le_rfl
  have second (v w : DSet X) : #w.val ≤ #(best v w).val := by
    dsimp [best]; split <;> first | exact le_rfl | exact le_of_not_ge ‹_›
  let G : ℕ → DSet X := Nat.rec D₀ (fun n s => best s (D n))
  let k (n : ℕ) := #(G n).val
  have km : Monotone k := monotone_nat_of_le_succ fun n => first (G n) (D n)
  have kiy (n : ℕ) : ℵ₀ ≤ k n := h₀.trans (km (Nat.zero_le n))
  have hD (n : ℕ) : #(D n).val ≤ k (n+1) := second _ _
  let Y := ⋃ n, (D n).val
  let P (n : ℕ) := {x : X | x ∈ Y ∧
      ∀ u : ShelahOpenCount.O X, x ∈ u.val → k n < #(u.val ∩ Y : Set X)}
  have hdec : Antitone P := fun i j hij _ hx => ⟨hx.1,fun u hu => (km hij).trans_lt (hx.2 u hu)⟩
  by_cases h : ∀ n, (P n).Infinite
  · obtain ⟨U,hU,hd⟩ := ShelahOpenCount.disjoint_meeting_nested P hdec h
    have rich (n : ℕ) : ∃ j, k n < #((U n).val ∩ (D j).val : Set X) := by
      obtain ⟨x,hxp,hxu⟩ := hU n
      by_contra! hno
      apply (hxp.2 _ hxu).not_ge
      rw [show (U n).val ∩ Y = ⋃ j, (U n).val ∩ (D j).val from inter_iUnion ..]
      calc _ ≤ _ := mk_iUnion_le_sum_mk
           _ ≤ _ := sum_le_sum _ (fun _ : ℕ => k n) hno
           _ = _ := by simp only [sum_const, lift_eq_id, mk_eq_aleph0, id_eq, aleph0_mul_eq (kiy n)]
    choose j hj using rich
    let V (n : ℕ) : DSet X := ⟨(U n).val ∩ (D (j n)).val,
        discrete_subset (D (j n)).property inter_subset_right⟩
    let E : DSet X := ⟨_,open_disjoint_union U hd V (fun _ => inter_subset_left)⟩
    obtain ⟨l,hl⟩ := hbad E
    exact hl.not_ge ((hD l).trans ((hj (l+1)).le.trans
        (mk_le_mk_of_subset (subset_iUnion (fun n => (V n).val) (l+1)))))
  · push Not at h
    obtain ⟨n,hn⟩ := h
    let Z := Y \ P n
    have hYZ : #Y ≤ #Z := by
      obtain ⟨i,hi⟩ := hbad (G n)
      have hY : ℵ₀ < #Y := (kiy n).trans_lt (hi.trans_le
          (mk_le_mk_of_subset (subset_iUnion (fun j => (D j).val) i)))
      have : Finite (P n) := hn.to_subtype
      by_contra! hz
      exact (add_lt_of_lt hY.le hz (lt_aleph0_of_finite _ |>.trans hY)).not_ge
          (le_mk_sdiff_add_mk Y (P n))
    have hmin : Order.succ (k n) < #Z := by
      obtain ⟨i,hi⟩ := hbad (G n)
      obtain ⟨j,hj⟩ := hbad (D i)
      exact (Order.succ_le_of_lt hi).trans_lt
          (hj.trans_le ((mk_le_mk_of_subset (subset_iUnion (fun j => (D j).val) j)).trans hYZ))
    have hsmall (z : Z) : ∃ u : ShelahOpenCount.O X, z.val ∈ u.val ∧
        #(u.val ∩ Y : Set X) ≤ k n := by
      have hh : ¬ ∀ u : ShelahOpenCount.O X, z.val ∈ u.val → k n < #(u.val ∩ Y : Set X) :=
        fun h => z.property.2 ⟨z.property.1,h⟩
      push Not at hh; exact hh
    choose u hu hc using hsmall
    let F (z : Z) : Set Z := Subtype.val ⁻¹' (u z).val
    have hF (z : Z) : #(F z) ≤ k n := by
      let emb (i : F z) : (↑((u z).val ∩ Y : Set X)) := ⟨i.val.val,i.property,i.val.property.1⟩
      exact (mk_le_of_injective (f := emb) fun _ _ he =>
        Subtype.ext (Subtype.ext (congrArg
            (fun t : (↑((u z).val ∩ Y : Set X)) => t.val) he))).trans (hc z)
    have sizeD (i : ℕ) : #(D i).val < #Z := by
      obtain ⟨j,hj⟩ := hbad (D i)
      exact hj.trans_le ((mk_le_mk_of_subset (subset_iUnion (fun j => (D j).val) j)).trans hYZ)
    have cofinal {b : Cardinal.{0}} (h : b < #Z) (hb : ℵ₀ ≤ b) : ∃ i, b < #(D i).val := by
      by_contra! hh
      apply h.not_ge
      calc
        #Z ≤ #Y := mk_le_mk_of_subset sdiff_subset
        _ ≤ _ := mk_iUnion_le_sum_mk
        _ ≤ _ := sum_le_sum _ (fun _ : ℕ => b) hh
        _ = b := by simp only [sum_const, lift_eq_id, mk_eq_aleph0, id_eq, aleph0_mul_eq hb]
    have close {b : Cardinal.{0}} (h : b < #Z) (hb : ℵ₀ ≤ b) : Order.succ b < #Z := by
      obtain ⟨j,hj⟩ := cofinal h hb
      exact (Order.succ_le_of_lt hj).trans_lt (sizeD j)
    let r : ℕ → Cardinal.{0} := Nat.rec (Order.succ (k n))
        (fun i c => Order.succ (max c #(D i).val))
    have hr : StrictMono r := strictMono_nat_of_lt_succ fun i =>
        (le_max_left ..).trans_lt (Order.lt_succ _)
    have hrk (i : ℕ) : k n < r i :=
        (show k n < r 0 from Order.lt_succ _).trans_le (hr.monotone (Nat.zero_le i))
    have hreg : ∀ i, Cardinal.IsRegular (r i)
      | 0 => isRegular_succ (kiy n)
      | i+1 => isRegular_succ (((kiy n).trans (hrk i).le).trans (le_max_left ..))
    have hrz (i : ℕ) : r i < #Z := by
      induction i with
      | zero => exact hmin
      | succ i h =>
        exact close (max_lt h (sizeD _))
          (((kiy n).trans (hrk i).le).trans (le_max_left ..))
    have hbd : BddAbove (range r) := ⟨#Z,fun _ ⟨i,hi⟩ => hi ▸ (hrz i).le⟩
    have hsup : (⨆ i, r i) = #Z := by
      apply le_antisymm (ciSup_le fun i => (hrz i).le)
      by_contra! hh
      obtain ⟨i,hi⟩ := cofinal hh (((kiy n).trans (hrk 0).le).trans (le_ciSup (f := r) hbd 0))
      exact hi.not_ge ((le_max_right (r i) _).trans ((Order.le_succ _).trans
        (show r (i+1) ≤ _ from le_ciSup (f := r) hbd (i+1))))
    obtain ⟨E,hE,hef⟩ := hfree Z F _ (kiy n) hF hmin r hr hreg (fun i => ⟨hrk i,hrz i⟩) hsup
    let M : Set X := Subtype.val '' E
    have hdd : IsDiscrete M := by
      apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
      rintro x ⟨a,ha,rfl⟩
      refine ⟨(u a).val,(u a).property,?_⟩
      ext y
      constructor
      · rintro ⟨hu',b,hb,rfl⟩
        by_contra hne
        apply hef a ha b hb _ hu'
        exact fun he => hne (congrArg Subtype.val he.symm)
      · rintro rfl
        exact ⟨hu a,⟨a,ha,rfl⟩⟩
    obtain ⟨i,hi⟩ := hbad ⟨M,hdd⟩
    have hm : #M = #Z := (mk_image_eq Subtype.val_injective).trans hE
    exact hi.not_ge ((mk_le_mk_of_subset (subset_iUnion (fun j => (D j).val) i)).trans
        (hYZ.trans_eq hm.symm))

end TopologyByExample.ShelahDirected

end
end _Consolidated_005
