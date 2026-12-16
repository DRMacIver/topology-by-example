/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Finset.Max
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.W.Cardinal
public import Mathlib.Order.CompleteBooleanAlgebra
public import Mathlib.Order.OrderIsoNat
public import Mathlib.Order.WellQuasiOrder
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Basic
public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Ordinal.FundamentalSequence
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.DerivedSet
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.NatEmbedding
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.Separation.Bundle01

/-!
# `TopologyByExample.Theorems.NumberOfOpenSets.Bundle01`

Consolidated from 19 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Fibers
section _Consolidated_001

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
  exact (mk_le_of_injective inj).trans_eq (by simp)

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
         _ = M ^ #r := by simp
         _ ≤ M := pow_le hi (lt_aleph0_of_finite _)
  calc
    _ = #(ℕ → ∀ i, A i) := by simp
    _ ≤ _ := mk_le_of_injective inj
    _ = #R * #Q := by simp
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
    (mk_Iio_lt a (by simp [J])).trans_eq hJ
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
    calc m ^ d = #(d.out → J) := by simp [hJ]
         _ ≤ _ := mk_le_of_injective inj
         _ = _ := mk_sigma _
         _ ≤ _ := sum_le_sum _ (fun _ : J => m) fun a => by simpa using hd _ (hi a)
         _ = m * m := by simp [hJ,sum_const]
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
       _ = _ := by simp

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
         _ = _ := by simp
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
    simpa [W,mk_prod,mul_eq_self hJ] using htail p.2
  let emb (q : J × J) : A q.2.val ↪ A (e q) := ((le_def _ _).mp (he q).2).some
  let enc (f : J → ∀ j : J, A j.val) (q : J × J) : A (e q) := emb q (f q.1 q.2)
  have hinj : Injective enc := by
    intro f g h
    funext i j
    exact (emb (i,j)).injective (congrFun h (i,j))
  have hfix : P ^ #J ≤ P := by
    calc P ^ #J = #(J → ∀ j : J, A j.val) := by simp [← hval,val]
         _ ≤ _ := mk_le_of_injective hinj
         _ ≤ _ := cardinal_restrict A hA e
  exact ⟨#J,hJ,mk_set_le _,le_antisymm hbound ((power_le_power_right hbig.le).trans hfix)⟩

end TopologyByExample.ShelahProducts

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Splitting
section _Consolidated_003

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
  have hW : #W = w := by simp [W,Order.succ_eq_add_one,add_one_eq hw]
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
    _ = #R * H := by simp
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
  simp [D]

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
         _ = _ := by simp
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
  simp [iUnion_singleton_eq_range,mk_range_eq x hinj]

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
           _ = _ := by simp [aleph0_mul_eq (kiy n)]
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
        _ = b := by simp [aleph0_mul_eq hb]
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

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.CountablePower
section _Consolidated_006

/-!
# Countable powers of the number of open subsets

The compact Hausdorff case of Shelah, Sh:233, Conclusion 2.13(2): if the weight-and-spread
inequality of Lemma 2.14 holds, then the number of open subsets of an infinite compact Hausdorff
space is a fixed point of countable exponentiation.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Cardinal Set Function
namespace TopologyByExample.ShelahAssembly

open ShelahDirected ShelahReduction
variable {X : Type} [TopologicalSpace X]

/-- The supremum of the numbers of subsets of discrete subspaces. -/
noncomputable def discreteSubsetPowers (X : Type) [TopologicalSpace X] :=
  ⨆ D : DSet X, (2 : Cardinal) ^ #D.val

/-- Every subset of a discrete subspace is the trace of an open set. -/
theorem discrete_power_le_open (D : DSet X) : 2 ^ #D.val ≤ #{U : Set X | IsOpen U} := by
  let restrict (u : ShelahOpenCount.O X) := (Subtype.val : D.val → X) ⁻¹' u.val
  have hs : Surjective restrict := by
    intro t
    have hsub : Subtype.val '' t ⊆ D.val := by rintro _ ⟨z,_,rfl⟩; exact z.property
    obtain ⟨w,hw,hc⟩ := isDiscrete_iff_forall_subset_exists_isOpen.mp D.property _ hsub
    refine ⟨⟨w,hw⟩,?_⟩
    ext z
    constructor
    · intro hz
      obtain ⟨y,hy,he⟩ := (show z.val ∈ Subtype.val '' t from
          hc ▸ (show _ ∈ w ∩ D.val from ⟨hz,z.property⟩))
      exact Subtype.ext he ▸ hy
    · intro hz
      have h : z.val ∈ Subtype.val '' t := ⟨z,hz,rfl⟩
      rw [← hc] at h
      exact h.1
  exact mk_set.symm.le.trans (mk_le_of_surjective hs)

/-- The weight and spread assertion required from Shelah, Sh:233, Lemma 2.14. -/
def WeightSpread (X : Type) [TopologicalSpace X] : Prop :=
  discretePowers X ≤ discreteSubsetPowers X

/-- The weight-and-spread inequality and countable directedness of discrete sizes make the
number of open sets of an infinite compact Hausdorff space a fixed point of `· ^ ℵ₀`. -/
theorem of_weight_spread (X : Type) [TopologicalSpace X] [T2Space X] [CompactSpace X] [Infinite X]
    (hw : WeightSpread X) (hc : CountablyDirected X) :
    (#{U : Set X | IsOpen U}) ^ ℵ₀ = #{U : Set X | IsOpen U} := by
  have : Nonempty (DSet X) := ⟨(countable_discrete (X := X)).choose⟩
  by_contra hh
  have hbad :=
    lt_of_le_of_ne (self_le_power (#{U : Set X | IsOpen U}) one_le_aleph0) (Ne.symm hh)
  obtain ⟨A,_,_,hb,hs⟩ := ShelahOpenCount.critical_sequence (ShelahOpenCount.continuum_bound X) hbad
  let L := ⨆ n, #(A n)
  have hcL : L ≤ discretePowers X := by
    by_contra! h
    obtain ⟨n,hn⟩ := exists_lt_of_lt_ciSup h
    exact hh (of_discrete_powers X ((power_le_power_right hn.le).trans (hb n).2))
  have hex (n : ℕ) : ∃ D : DSet X, #(A n) < 2 ^ #D.val := by
    apply exists_lt_of_lt_ciSup
    have hlt : #(A n) < L := by
      apply lt_of_le_of_ne (le_ciSup bddAbove_of_small _)
      intro he
      exact hs.not_ge (he ▸ (hb n).2)
    exact hlt.trans_le (hcL.trans hw)
  choose D hd using hex
  obtain ⟨E,hE⟩ := hc D
  have hLE : L ≤ 2 ^ #E.val := ciSup_le fun n =>
      (hd n).le.trans (power_le_power_left two_ne_zero (hE n))
  have hi : ℵ₀ ≤ #E.val := by
    by_contra! h
    have hp : (2 : Cardinal) ^ #E.val < ℵ₀ := power_lt_aleph0 (natCast_lt_aleph0 (n := 2)) h
    exact hp.not_ge (((hb 0).1.trans (le_ciSup bddAbove_of_small 0)).trans hLE)
  apply hs.not_ge
  calc
    L ^ ℵ₀ ≤ (2 ^ #E.val) ^ ℵ₀ := power_le_power_right hLE
    _ = 2 ^ #E.val := by rw [← power_mul,mul_comm,aleph0_mul_eq hi]
    _ ≤ _ := discrete_power_le_open E

/-- In an infinite compact Hausdorff space satisfying the weight-and-spread inequality, the
number of open sets is a fixed point of countable exponentiation. -/
theorem countable_power_of_weightSpread (X : Type) [TopologicalSpace X] [T2Space X]
    [CompactSpace X] [Infinite X]
    (hw : WeightSpread X) : (#{U : Set X | IsOpen U}) ^ ℵ₀ = #{U : Set X | IsOpen U} :=
  of_weight_spread X hw <| directed_of_free_set_sequence
    fun Z F κ hi hF _ r hr reg bounds sup =>
      TopologyByExample.Hajnal.countable_cofinal_free_set Z F κ hi hF r hr reg bounds sup

end TopologyByExample.ShelahAssembly

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Thin
section _Consolidated_007

/-!
# Thinning a family of discrete blocks

A continuous map distinguishes the points in each block and is constant on every
later block. The images of all other blocks can be covered, up to closure, by
the images of the earlier points and one representative per later block. After
deleting these closed sets, sufficiently large blocks retain their cardinalities
and form one discrete subspace.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal
open TopologyByExample.Cardinals

namespace TopologyByExample.ShelahThin

/-- Pospíšil's inequality bounds the cardinality of a closure in a Hausdorff space. -/
theorem closure_bound {Y : Type} [TopologicalSpace Y] [T2Space Y] {S : Set Y} {b : Cardinal}
    (hω : ℵ₀ ≤ b) (hS : #S ≤ b) : #(closure S) ≤ 2 ^ ((2 : Cardinal) ^ b) := by
  let f : S → closure S := Set.inclusion subset_closure
  have hd : Dense (range f) := (denseRange_inclusion_iff subset_closure).mpr subset_rfl
  have hb : density (closure S) ≤ b := (density_le_of_dense hd).trans
    (max_le hω (mk_range_le.trans hS))
  exact ((mk_le_card _).trans (card_le_two_pow_two_pow_density _)).trans
    (power_le_power_left two_ne_zero (power_le_power_left two_ne_zero hb))

/-- Discrete blocks large enough to survive their earlier points and the common
images of all later blocks admit a single discrete set dominating their sizes. -/
theorem thin_blocks {I X : Type} [LinearOrder I] [TopologicalSpace X]
    (D : I → Set X) (hn : ∀ i, (D i).Nonempty) (hd : ∀ i, IsDiscrete (D i))
    (π : ∀ i, X → (D i → ℝ)) (hc : ∀ i, Continuous (π i))
    (hi : ∀ i, InjOn (π i) (D i))
    (hconst : ∀ i j, i < j → ∀ x ∈ D j, ∀ y ∈ D j, π i x = π i y)
    (hsize : ∀ i, (2 : Cardinal) ^ ((2 : Cardinal) ^ max ℵ₀ (max #I #(⋃ j < i, D j))) < #(D i)) :
    ∃ E : Set X, IsDiscrete E ∧ ∀ i, #(D i) ≤ #E := by
  classical
  choose r hr using hn
  let past (i : I) := ⋃ j < i, D j
  let b (i : I) := max ℵ₀ (max #I #(past i))
  let W (i : I) := past i ∪ range r
  let K (i : I) := closure (π i '' W i)
  let F (i : I) := π i ⁻¹' K i
  let B (i : I) := D i \ F i
  have hω (i : I) : ℵ₀ ≤ b i := le_max_left _ _
  have hclosed (i : I) : IsClosed (F i) := isClosed_closure.preimage (hc i)
  have hK (i : I) : #(K i) ≤ 2 ^ ((2 : Cardinal) ^ b i) := by
    apply closure_bound (hω i)
    apply mk_image_le.trans
    exact (mk_union_le _ _).trans (add_le_of_le (hω i)
      ((le_max_right _ _).trans (le_max_right _ _))
      (mk_range_le.trans ((le_max_left _ _).trans (le_max_right _ _))))
  have hB (i : I) : #(B i) = #(D i) := by
    apply mk_sdiff_eq_left'
    · apply aleph0_le_mk_set.mp
      exact (hω i).trans (((Cardinal.cantor (b i)).le.trans (Cardinal.cantor _).le).trans
        (hsize i).le)
    · let f (x : (D i ∩ F i : Set X)) : K i := ⟨π i x, x.property.2⟩
      have hf : Function.Injective f := fun x y h ↦ Subtype.ext <|
        hi i x.property.1 y.property.1 (congrArg Subtype.val h)
      exact (mk_le_of_injective hf).trans_lt ((hK i).trans_lt (hsize i))
  have outside {i j : I} (hne : i ≠ j) {x : X} (hx : x ∈ D j) : x ∈ F i := by
    apply subset_closure
    rcases lt_or_gt_of_ne hne with h | h
    · exact ⟨r j, Or.inr (mem_range_self j), (hconst i j h x hx _ (hr j)).symm⟩
    · exact ⟨x, Or.inl (mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨h, hx⟩⟩), rfl⟩
  refine ⟨⋃ i, B i, ?_, fun i ↦ hB i ▸ mk_le_mk_of_subset (subset_iUnion B i)⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨V, hv, hVD⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd i) x hi.1
  refine ⟨V ∩ (F i)ᶜ, hv.inter (hclosed i).isOpen_compl, subset_antisymm ?_ ?_⟩
  · rintro y ⟨⟨hy, hyF⟩, hyB⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hyB
    by_cases h : i = j
    · subst j
      exact hVD ▸ (show y ∈ V ∩ D i from ⟨hy, hj.1⟩)
    · exact (hyF (outside h hj.1)).elim
  · exact singleton_subset_iff.mpr ⟨⟨(show x ∈ V ∩ D i from hVD ▸ mem_singleton x).1, hi.2⟩, hx⟩

end TopologyByExample.ShelahThin

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Singular
section _Consolidated_008

/-!
# Attaining the spread when it is a singular strong limit

Choose a cofinal family of discrete blocks. A continuous map separates the points
in each block and is constant on every later block. The thinning lemma then
produces a discrete union of the required cardinality.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section


open Cardinal Set Function Order
open TopologyByExample.Cardinals
namespace TopologyByExample.ShelahSingular

variable {X : Type} [TopologicalSpace X]

/-- For a discrete subset `D` of a normal `T₁` space `X` there is a continuous map
`X → (D → ℝ)` that is injective on `D`. -/
theorem projection [T1Space X] [NormalSpace X] (D : Set X) (hd : IsDiscrete D) :
    ∃ p : X → D → ℝ, Continuous p ∧ InjOn p D := by
  classical
  have iso (x : D) : ∃ f : C(X,ℝ), f x = 0 ∧ ∀ y : D, y ≠ x → f y = 1 := by
    obtain ⟨U,ho,hU⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd _ x.property
    have hx : x.val ∈ U := (show x.val ∈ U ∩ D from hU ▸ mem_singleton _).1
    obtain ⟨f,hf,ho',_⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (X := X) (x := x.val)) ho.isClosed_compl (by
        apply disjoint_left.mpr
        intro z hz hc
        exact hc ((mem_singleton_iff.mp hz) ▸ hx))
    refine ⟨f,hf (mem_singleton x.val),fun y hn => ho' ?_⟩
    intro hy
    exact hn (Subtype.ext (show y.val ∈ ({x.val} : Set X) from
        hU ▸ (show _ ∈ U ∩ D from ⟨hy,y.property⟩)))
  choose f hf hh using iso
  refine ⟨fun z x => f x z,continuous_pi fun x => (f x).continuous,?_⟩
  intro a ha b hb he
  by_contra hn
  have eq := congrFun he (⟨a,ha⟩ : D)
  have h₁ := hf ⟨a,ha⟩
  have h₂ := hh ⟨a,ha⟩ ⟨b,hb⟩ (fun h => hn (congrArg Subtype.val h.symm))
  exact zero_ne_one (h₁.symm.trans (eq.trans h₂))

theorem large_fiber {Y K : Type} (S : Set Y) (f : Y → K) (b : Cardinal)
    (hc : #K * b < #S) : ∃ k, b < #(S ∩ f ⁻¹' {k} : Set Y) := by
  by_contra! h
  let enc (s : S) : Σ k : K, (S ∩ f ⁻¹' {k} : Set Y) :=
    ⟨f s.val,s.val,s.property,rfl⟩
  have hi : Injective enc := by
    intro a b he
    exact Subtype.ext (congrArg (fun p : Σ k : K, (S ∩ f ⁻¹' {k} : Set Y) => p.2.val) he)
  apply hc.not_ge
  calc
    _ ≤ _ := mk_le_of_injective hi
    _ = _ := mk_sigma _
    _ ≤ _ := sum_le_sum _ (fun _ : K => b) h
    _ = _ := by simp

/-- A discrete subspace of cardinality strictly below the spread bound. -/
abbrev Block (X : Type) [TopologicalSpace X] (s : Cardinal.{0}) :=
  {D : ShelahDirected.DSet X // #D.val < s}

/-- A map to a product of real lines separating the points of a discrete block. -/
noncomputable def proj [T1Space X] [NormalSpace X] {s : Cardinal.{0}} (d : Block X s) :
    X → (d.val.val → ℝ) := (projection d.val.val d.val.property).choose

/-- At each stage the old point sets and all real coordinates have cardinality below s. -/
theorem next_block [T1Space X] [NormalSpace X] {s : Cardinal.{0}} (hsl : IsStrongLimit s)
    (hω : ℵ₀ < s) (hlarge : ∀ b < s, ∃ d : Block X s, b < #d.val.val)
    {J : Type} (hj : #J < s.ord.cof) (old : J → Block X s) (τ goal : Cardinal.{0})
    (hτ : τ < s) (hg : goal < s) :
    ∃ D : Block X s, goal < #D.val.val ∧
      ((2 : Cardinal) ^ ((2 : Cardinal) ^ max ℵ₀ (max τ #(⋃ j, (old j).val.val)))) < #D.val.val ∧
      ∀ j, ∀ x ∈ D.val.val, ∀ y ∈ D.val.val, proj (old j) x = proj (old j) y := by
  classical
  let M := Σ j, (old j).val.val
  have hM : #M < s := by
    calc #M = _ := mk_sigma _
         _ ≤ _ := sum_le_mk_mul_iSup _
         _ < s := mul_lt_of_lt hω.le (hj.trans_le (Ordinal.cof_ord_le _))
           (iSup_lt_of_lt_cof_ord hj fun j => (old j).property)
  have hU : #(⋃ j, (old j).val.val) < s :=
      mk_iUnion_le_sum_mk.trans_lt ((mk_sigma _).symm.trans_lt hM)
  let B := max ℵ₀ (max τ #(⋃ j, (old j).val.val))
  let f (x : X) (m : M) : ℝ := proj (old m.1) x m.2
  let b := max goal ((2 : Cardinal) ^ ((2 : Cardinal) ^ B))
  have hb : b < s := max_lt hg
      (hsl.isStrongPrelimit (hsl.isStrongPrelimit (max_lt hω (max_lt hτ hU))))
  have hc : #(M → ℝ) < s := by
    rw [mk_arrow,lift_id,lift_id,mk_real,← two_power_aleph0,← power_mul]
    exact hsl.isStrongPrelimit (mul_lt_of_lt hω.le hω hM)
  obtain ⟨a,ha⟩ := hlarge _ (mul_lt_of_lt hω.le hc hb)
  obtain ⟨k,hk⟩ := large_fiber a.val.val f b ha
  let v := a.val.val ∩ f ⁻¹' {k}
  let d : Block X s := ⟨⟨v,ShelahDirected.discrete_subset a.val.property inter_subset_left⟩,
    (mk_le_mk_of_subset (show v ⊆ a.val.val from inter_subset_left)).trans_lt a.property⟩
  refine ⟨d,(le_max_left ..).trans_lt hk,(le_max_right ..).trans_lt hk,?_⟩
  intro j x hx y hy
  have hxy : f x = f y := (mem_singleton_iff.mp hx.2).trans (mem_singleton_iff.mp hy.2).symm
  exact funext fun i => congrFun hxy ⟨j,i⟩

theorem cofinal_goals (s : Cardinal.{0}) :
    ∃ q : s.ord.cof.ord.ToType → Cardinal.{0}, (∀ i, q i < s) ∧
      ∀ c < s, ∃ i, c ≤ q i := by
  obtain ⟨f,hf⟩ := Ordinal.exists_isFundamentalSeq (o := s.ord) rfl
  let q (i : s.ord.cof.ord.ToType) := (f (Ordinal.ToType.mk.symm i)).val.card
  refine ⟨q,fun i => lt_ord.mp (f _).property,?_⟩
  intro c hc
  have ho := ord_lt_ord.mpr hc
  obtain ⟨o,⟨j,rfl⟩,h⟩ := hf.isCofinal_range ⟨c.ord,ho⟩
  exact ⟨Ordinal.ToType.mk j,
      by simpa [q] using Ordinal.card_le_card (show c.ord ≤ (f j).val from h)⟩

/-- Separation of the cofinal stages. Every later block is indistinguishable to
all the earlier coordinates, and every earlier stage discards only a small set of values. -/
theorem blocks [T2Space X] [CompactSpace X]
    {s : Cardinal.{0}} (hspr : s = spread X) (hsing : Cardinal.IsSingular s) (hsl : IsStrongLimit s)
    (hnone : ∀ D : ShelahDirected.DSet X, #D.val < s) :
    let I := s.ord.cof.ord.ToType
    ∃ D : I → Block X s,
      (∀ c < s, ∃ i, c < #(D i).val.val) ∧
      (∀ i, ((2 : Cardinal) ^ ((2 : Cardinal) ^ max ℵ₀ (max #I #(⋃ j < i, (D j).val.val)))) <
        #(D i).val.val) ∧
      ∀ i j, i < j → ∀ x ∈ (D j).val.val, ∀ y ∈ (D j).val.val, proj (D i) x = proj (D i) y := by
  classical
  let I := s.ord.cof.ord.ToType
  have hI : #I = s.ord.cof := mk_ord_toType _
  have hIlt : #I < s := hI.trans_lt hsing.cof_ord_lt
  have hω : ℵ₀ < s := lt_of_le_of_ne hsing.aleph0_le (fun h => not_isSingular_aleph0 (h ▸ hsing))
  have hlarge (c : Cardinal.{0}) (hc : c < s) : ∃ d : Block X s, c < #d.val.val := by
    by_contra! hh
    have hcell : ∀ D : ShelahDirected.DSet X, #D.val ≤ c := fun D => hh ⟨D,hnone D⟩
    apply (max_lt hω hc).not_ge
    rw [hspr]
    apply max_le (le_max_left ..)
    apply csSup_le
    · exact ⟨0,∅,inferInstance,by simp⟩
    · rintro _ ⟨D,hD,rfl⟩
      exact (hcell ⟨D,isDiscrete_iff_discreteTopology.mpr hD⟩).trans (le_max_right ..)
  obtain ⟨q,hq,hcof⟩ := cofinal_goals s
  have hio (i : I) : #(Iio i) < s.ord.cof := (mk_Iio_lt i (by simp [I])).trans_eq hI
  let stage (i : I) (f : ∀ j : I, j < i → Block X s) :=
    next_block hsl hω hlarge (hio i) (fun j => f j.val j.property) #I (q i) hIlt (hq i)
  let pick (i : I) (f : ∀ j : I, j < i → Block X s) := (stage i f).choose
  let D := wellFounded_lt.fix pick
  have eqn (i : I) : D i = pick i (fun j _ => D j) := WellFounded.fix_eq _ _ i
  have spec (i : I) := (stage i (fun j _ => D j)).choose_spec
  refine ⟨D,?_,?_,?_⟩
  · intro c hc
    obtain ⟨i,hi⟩ := hcof c hc
    exact ⟨i,hi.trans_lt ((spec i).1.trans_eq
        (congrArg (fun v : Block X s => #v.val.val) (eqn i).symm))⟩
  · intro i
    have hh := (spec i).2.1.trans_eq (congrArg (fun v : Block X s => #v.val.val) (eqn i).symm)
    simpa only [iUnion_coe_set,mem_Iio] using hh
  · intro i j hij x hx y hy
    apply (spec j).2.2 (⟨i,hij⟩ : Iio j)
    · simpa only [eqn j] using hx
    · simpa only [eqn j] using hy


/-- In a compact Hausdorff space whose spread is a singular strong limit cardinal, the
spread is attained by a discrete subspace. -/
theorem attained (X : Type) [TopologicalSpace X] [T2Space X] [CompactSpace X]
    (hs : (spread X).IsSingular) (hl : (spread X).IsStrongLimit) :
    ∃ E : Set X, IsDiscrete E ∧ spread X ≤ #E := by
  classical
  by_contra! hn
  have hnone (D : ShelahDirected.DSet X) : #D.val < spread X := hn D.val D.property
  obtain ⟨D,cof,size,const⟩ := blocks (X := X) rfl hs hl hnone
  have hnD (i) : (D i).val.val.Nonempty := by
    apply Cardinal.mk_set_ne_zero_iff.mp
    exact (zero_le.trans_lt (size i)).ne'
  obtain ⟨E,hd,hE⟩ := ShelahThin.thin_blocks (fun i => (D i).val.val) hnD
      (fun i => (D i).val.property)
    (fun i => proj (D i)) (fun i => (projection _ (D i).val.property).choose_spec.1)
    (fun i => (projection _ (D i).val.property).choose_spec.2) const size
  obtain ⟨i,hi⟩ := cof _ (hn E hd)
  exact hi.not_ge (hE i)

end TopologyByExample.ShelahSingular

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Independent
section _Consolidated_009

/-!
# Independent pairs of regular opens and discrete sets

These are the Boolean-algebra induction and compactness steps from §2.14 of
Saharon Shelah, *Remarks on the numbers of ideals of Boolean algebra and open
sets of a topology*. They also work for relatively compact neighborhoods.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section
open Set
namespace TopologyByExample.ShelahWeight

variable {I B : Type*} [LinearOrder I] [BooleanAlgebra B]

/-- Hypotheses available after pressing down the upper and lower projections
in Shelah's chain. They involve only finite algebra operations. -/
structure Projected (C : I → Set B) (u v : I → B) (a b : B) : Prop where
  /-- The two constant projections leave a nonzero interval. -/
  gap : ¬ a ≤ b
  /-- The upper projection belongs to every selected stage. -/
  mem_hi : ∀ i, a ∈ C i
  /-- The lower projection belongs to every selected stage. -/
  mem_lo : ∀ i, b ∈ C i
  /-- Each stage is closed under binary meets. -/
  inf_mem : ∀ i {x y}, x ∈ C i → y ∈ C i → x ⊓ y ∈ C i
  /-- Each stage is closed under complementation. -/
  compl_mem : ∀ i {x}, x ∈ C i → xᶜ ∈ C i
  /-- Earlier inner opens belong to every later stage. -/
  old_u : ∀ i j, i < j → u i ∈ C j
  /-- Earlier outer opens belong to every later stage. -/
  old_v : ∀ i j, i < j → v i ∈ C j
  /-- The constant upper projection is the least old upper bound on the inner open. -/
  upper : ∀ i {x}, x ∈ C i → u i ≤ x → a ≤ x
  /-- The constant lower projection is the greatest old lower bound on the outer open. -/
  lower : ∀ i {x}, x ∈ C i → x ≤ v i → x ≤ b

/-- Arbitrary finite positive and negative specifications have nonzero Boolean meet. -/
theorem finite_patterns {C : I → Set B} {u v : I → B} {a b : B} (h : Projected C u v a b)
    (w : I → Bool) (s : Finset I) :
    ∃ z : B, z ≠ ⊥ ∧ z ≤ a ∧ z ≤ bᶜ ∧
      (∀ i ∈ s, z ≤ if w i then u i else (v i)ᶜ) ∧
      ∀ j, (∀ i ∈ s, i < j) → z ∈ C j := by
  classical
  induction s using Finset.induction_on_max with
  | empty =>
    refine ⟨a ⊓ bᶜ, ?_, inf_le_left, inf_le_right, by simp, fun j _ ↦ ?_⟩
    · intro h0
      exact h.gap (by simpa using (le_compl_iff_disjoint_right.mpr
        (disjoint_iff.mpr h0) : a ≤ bᶜᶜ))
    · exact h.inf_mem j (h.mem_hi j) (h.compl_mem j (h.mem_lo j))
  | insert i s hlt ih =>
    obtain ⟨z, hz, hza, hzb, hs, hmem⟩ := ih
    have hzi := hmem i hlt
    let q := if w i then u i else (v i)ᶜ
    have hq : z ⊓ q ≠ ⊥ := by
      intro h0
      cases hi : w i with
      | false =>
        have hzv : z ≤ v i := by
          simpa [q, hi] using (le_compl_iff_disjoint_right.mpr (disjoint_iff.mpr h0) : z ≤ qᶜ)
        exact hz (le_bot_iff.mp ((le_inf (h.lower i hzi hzv) hzb).trans_eq inf_compl_eq_bot))
      | true =>
        have huz : u i ≤ zᶜ := by
          simpa [q, hi] using (le_compl_iff_disjoint_left.mpr (disjoint_iff.mpr h0) : q ≤ zᶜ)
        have hzz := hza.trans (h.upper i (h.compl_mem i hzi) huz)
        exact hz (by simpa using (disjoint_self.mp (le_compl_iff_disjoint_right.mp hzz)))
    refine ⟨z ⊓ q, hq, inf_le_left.trans hza, inf_le_left.trans hzb, ?_, ?_⟩
    · intro j hj
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact inf_le_right
      · exact inf_le_left.trans (hs _ hj)
    · intro j hj
      refine h.inf_mem j (hmem j fun m hm ↦ hj _ (Finset.mem_insert_of_mem hm)) ?_
      have hij := hj i (Finset.mem_insert_self _ _)
      cases hi : w i with
      | false => simpa [q, hi] using h.compl_mem j (h.old_v i j hij)
      | true => simpa [q, hi] using h.old_u i j hij

variable {X : Type*} [TopologicalSpace X]

/-- Finite realizability of all single-positive patterns produces a relatively discrete
family once each inner open has compact closure inside its outer open. -/
theorem discrete_of_patterns {u v : I → Set X} (hv : ∀ i, IsOpen (v i))
    (hK : ∀ i, IsCompact (closure (u i))) (huv : ∀ i, closure (u i) ⊆ v i)
    (hp : ∀ i (s : Finset I), ∃ x ∈ u i, ∀ j ∈ s, j ≠ i → x ∉ v j) :
    ∃ f : I → X, Function.Injective f ∧ IsDiscrete (range f) := by
  classical
  have one (i : I) : ∃ x ∈ v i, ∀ j, j ≠ i → x ∉ v j := by
    let T (j : I) := if j = i then univ else (v j)ᶜ
    obtain ⟨x, hx, h⟩ := (hK i).inter_iInter_nonempty T
      (fun j ↦ by by_cases hj : j = i <;> simp [T, hj, (hv j).isClosed_compl]) (fun s ↦ by
        obtain ⟨x, hx, h⟩ := hp i s
        refine ⟨x, subset_closure hx, mem_iInter₂.mpr fun j hj ↦ ?_⟩
        by_cases hji : j = i
        · simp [T, hji]
        · simpa [T, hji] using h j hj hji)
    exact ⟨x, huv i hx, fun j hj ↦ by simpa [T, hj] using mem_iInter.mp h j⟩
  choose f hf he using one
  refine ⟨f, fun i j hij ↦ by
    by_contra hne
    exact he i j (Ne.symm hne) (hij ▸ hf j), ?_⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨i, rfl⟩
  refine ⟨v i, hv i, subset_antisymm ?_ (singleton_subset_iff.mpr ⟨hf i, ⟨i, rfl⟩⟩)⟩
  rintro _ ⟨hx, j, rfl⟩
  by_cases hji : j = i
  · simp [hji]
  · exact (he j i (Ne.symm hji) hx).elim

/-- The algebraic configurations of §2.14 give discrete subspaces of the original space. -/
theorem discrete_of_projected {C : I → Set (RegOpen X)} {u v : I → RegOpen X}
    {a b : RegOpen X} (h : Projected C u v a b)
    (hK : ∀ i, IsCompact (closure (u i).val)) (huv : ∀ i, closure (u i).val ⊆ (v i).val) :
    ∃ f : I → X, Function.Injective f ∧ IsDiscrete (range f) := by
  classical
  apply discrete_of_patterns (u := fun i ↦ (u i).val) (v := fun i ↦ (v i).val)
    (fun i ↦ (v i).isOpen) hK huv
  intro i s
  obtain ⟨z, hz, _, _, hloc, _⟩ := finite_patterns h (fun j ↦ decide (j = i)) (insert i s)
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp (RegOpen.eq_bot_iff'.not.mp hz)
  refine ⟨x, (show z ≤ u i by simpa using hloc i (Finset.mem_insert_self _ _)) hx, ?_⟩
  intro j hj hji
  have hzj : z ≤ (v j)ᶜ := by simpa [hji] using hloc j (Finset.mem_insert_of_mem hj)
  exact interior_subset (hzj hx)

end TopologyByExample.ShelahWeight

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Joins
section _Consolidated_010

/-!
# Small subfamilies with the same supremum

In §2.14 of Saharon Shelah, *Remarks on the numbers of ideals of Boolean algebra
and open sets of a topology*, the chain condition on the
regular open algebra controls how many terms are needed to form its joins.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal

namespace TopologyByExample.ShelahWeight

variable {B : Type} [CompleteBooleanAlgebra B]

/-- An antichain refining a family has a maximal possible union precisely when its
supremum covers that of the family. -/
theorem disjoint_refinement_sup (S : Set B) :
    ∃ D : Set B, D.Pairwise Disjoint ∧ (∀ d ∈ D, d ≠ ⊥ ∧ ∃ x ∈ S, d ≤ x) ∧
      sSup D = sSup S := by
  let P (D : Set B) := D.Pairwise Disjoint ∧ ∀ d ∈ D, d ≠ ⊥ ∧ ∃ x ∈ S, d ≤ x
  have hmax : ∃ D, Maximal P D := by
    apply zorn_subset {D | P D}
    intro c hc hchain
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun d hd ↦ subset_sUnion_of_mem hd⟩
    · rintro x ⟨d, hd, hx⟩ y ⟨e, he, hy⟩ hne
      obtain ⟨f, hf, hdf, hef⟩ := hchain.directedOn _ hd _ he
      exact (hc hf).1 (hdf hx) (hef hy) hne
    · rintro x ⟨d, hd, hx⟩
      exact (hc hd).2 x hx
  obtain ⟨D, hD⟩ := hmax
  refine ⟨D, hD.1.1, hD.1.2, le_antisymm (sSup_le ?_) (sSup_le ?_)⟩
  · intro d hd
    obtain ⟨s, hs, hds⟩ := (hD.1.2 _ hd).2
    exact hds.trans (le_sSup hs)
  · intro s hs
    by_contra hn
    let q := s ⊓ (sSup D)ᶜ
    have hq : q ≠ ⊥ := fun h ↦ hn (disjoint_compl_right_iff.mp (disjoint_iff.mpr h))
    have hdq (d) (hd : d ∈ D) : Disjoint q d :=
      (disjoint_compl_right.symm.mono inf_le_right (le_sSup hd))
    have hh : P (insert q D) := by
      refine ⟨?_, ?_⟩
      · rintro a (rfl | ha) b (rfl | hb) hab
        · exact (hab rfl).elim
        · exact hdq _ hb
        · exact (hdq _ ha).symm
        · exact hD.1.1 ha hb hab
      · rintro d (rfl | hd)
        · exact ⟨hq, s, hs, inf_le_left⟩
        · exact hD.1.2 _ hd
    have hmem := hD.2 hh (subset_insert q D) (mem_insert q D)
    exact hq (disjoint_self.mp (hdq q hmem))

/-- If every antichain of nonzero elements has size strictly below κ, every
supremum is witnessed by a subfamily of size strictly below κ. -/
theorem small_subfamily_sup (κ : Cardinal) (hc : ∀ D : Set B, D.Pairwise Disjoint →
    (∀ d ∈ D, d ≠ ⊥) → #D < κ) (S : Set B) :
    ∃ T ⊆ S, #T < κ ∧ sSup T = sSup S := by
  obtain ⟨D, hd, hb, he⟩ := disjoint_refinement_sup S
  choose f hf hdf using fun d : D ↦ (hb _ d.property).2
  have hsub : range f ⊆ S := by rintro _ ⟨d, rfl⟩; exact hf d
  refine ⟨range f, hsub, mk_range_le.trans_lt (hc D hd fun d hm ↦ (hb d hm).1),
    le_antisymm (sSup_le_sSup hsub) ?_⟩
  rw [← he]
  exact sSup_le fun d hm ↦ (hdf ⟨d, hm⟩).trans (le_sSup (mem_range_self _))

end TopologyByExample.ShelahWeight

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Cellularity
section _Consolidated_011

/-! # The Erdős–Tarski theorem on singular cellularity

If every antichain of nonzero elements in a complete Boolean algebra has
size below an infinite singular cardinal, their sizes have a uniform bound
strictly below that cardinal.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Function

namespace TopologyByExample.ShelahWeight

private theorem singular_scales (s : Cardinal.{0}) (hω : ℵ₀ ≤ s) (hs : s.ord.cof < s) :
    ∃ r : s.ord.cof.ord.ToType → Cardinal.{0}, (∀ i, r i < s) ∧
      ∀ d < s, ∃ i, d < r i := by
  classical
  let K := s.ord.ToType
  let J := s.ord.cof.ord.ToType
  obtain ⟨S,hco,hcard⟩ := Order.exists_cof_eq K
  have hJS : #J = #S := by simpa [K,J] using hcard.symm
  let e := (Cardinal.eq.mp hJS).some
  let r (i : J) := #(Iic (e i).val)
  have hlt (i : J) : r i < s := by
    have hh : #(Iio (e i).val) < s := by simpa [K] using mk_Iio_lt (e i).val (by simp [K])
    change #(Iic (e i).val) < s
    rw [← Iio_union_right]
    exact (mk_union_le ..).trans_lt (add_lt_of_lt hω hh (by
      simpa using (natCast_lt_aleph0 (n := 1)).trans_le hω))
  refine ⟨r,hlt,?_⟩
  intro d hd
  by_contra! hall
  have hu : (Set.univ : Set K) = ⋃ i : J, Iic (e i).val := by
    symm
    apply Set.eq_univ_of_forall
    intro x
    obtain ⟨y,hy,hxy⟩ := hco x
    exact mem_iUnion.mpr ⟨e.symm ⟨y,hy⟩, by simpa using hxy⟩
  have hbad : #(Set.univ : Set K) < s := by
    rw [hu]
    apply mk_iUnion_le_sum_mk.trans_lt
    exact (sum_le_sum _ (fun _ : J => d) hall).trans_lt
      (by rw [sum_const']; exact mul_lt_of_lt hω (by simpa [J] using hs) hd)
  simp [K] at hbad

private def Below {B : Type} [CompleteBooleanAlgebra B] (b : B) (U : Set B) : Prop :=
  U.Pairwise Disjoint ∧ ∀ x ∈ U, x ≠ ⊥ ∧ x ≤ b

private theorem union_below {B I : Type} [CompleteBooleanAlgebra B] (b : I → B)
    (hb : Pairwise (fun i j => Disjoint (b i) (b j))) (U : I → Set B)
    (hU : ∀ i, Below (b i) (U i)) : Below ⊤ (⋃ i, U i) := by
  constructor
  · intro x hx y hy hne
    obtain ⟨i,hi⟩ := mem_iUnion.mp hx
    obtain ⟨j,hj⟩ := mem_iUnion.mp hy
    by_cases he : i = j
    · subst j; exact (hU i).1 hi hj hne
    · exact (hb he).mono ((hU i).2 _ hi).2 ((hU j).2 _ hj).2
  · intro x hx
    obtain ⟨i,hi⟩ := mem_iUnion.mp hx
    exact ⟨((hU i).2 _ hi).1,le_top⟩

private theorem uniform_below {B P : Type} [CompleteBooleanAlgebra B] (s : Cardinal.{0})
    (hω : ℵ₀ ≤ s) (hs : s.ord.cof < s) (b : P → B)
    (hd : Pairwise (fun p q => Disjoint (b p) (b q)))
    (cc : ∀ U : Set B, Below ⊤ U → #U < s)
    (small : ∀ p, ∃ t < s, ∀ U, Below (b p) U → #U ≤ t) :
    ∃ d < s, ∀ p U, Below (b p) U → #U ≤ d := by
  classical
  let J := s.ord.cof.ord.ToType
  obtain ⟨r,hr,unbd⟩ := singular_scales s hω hs
  choose t ht htU using small
  by_contra! h
  let R := {v : P × Set B // Below (b v.1) v.2}
  have next (i : J) (old : ∀ j, j < i → R) :
      ∃ a : R, r i < #a.val.2 ∧ ∀ j (hj : j < i), t (old j hj).val.1 < #a.val.2 := by
    let v (j : Iio i) := t (old j j.property).val.1
    have hv : (⨆ j, v j) < s := Cardinal.iSup_lt_of_lt_cof_ord
      (by simpa [J] using mk_Iio_lt i (by simp [J])) (fun j => ht _)
    obtain ⟨p,U,hu,hsz⟩ := h _ (max_lt (hr i) hv)
    exact ⟨⟨⟨p,U⟩,hu⟩,(le_max_left ..).trans_lt hsz,fun j hj =>
      (le_ciSup (bddAbove_of_small (s := range v)) ⟨j,hj⟩).trans_lt
        ((le_max_right ..).trans_lt hsz)⟩
  let A (i : J) : R := wellFounded_lt.fix (C := fun _ : J => R)
    (fun j prev => (next j prev).choose) i
  have spec (i : J) : r i < #(A i).val.2 ∧ ∀ j < i, t (A j).val.1 < #(A i).val.2 := by
    have eqn : A i = (next i (fun j _ => A j)).choose := WellFounded.fix_eq ..
    exact eqn ▸ (next i (fun j _ => A j)).choose_spec
  have inj : Injective (fun i => (A i).val.1) := by
    have hm : StrictMono (fun i => t (A i).val.1) := fun i j hij =>
      ((spec j).2 i hij).trans_le (htU _ _ (A j).property)
    exact fun _ _ he => hm.injective (congrArg t he)
  let U (i : J) := (A i).val.2
  have hu := union_below (fun i => b (A i).val.1)
    (fun _ _ hne => hd (inj.ne hne)) U fun i => (A i).property
  obtain ⟨i,hi⟩ := unbd _ (cc _ hu)
  exact hi.not_ge ((spec i).1.le.trans (mk_le_mk_of_subset (subset_iUnion U i)))

private theorem cover_bound {B P : Type} [CompleteBooleanAlgebra B] (b : P → B)
    (hcov : sSup (range b) = ⊤) (d : Cardinal)
    (hu : ∀ p U, Below (b p) U → #U ≤ d) (A : Set B) (hA : Below ⊤ A) :
    #A ≤ #P * d := by
  classical
  have pick (a : A) : ∃ p, a.val ⊓ b p ≠ ⊥ := by
    by_contra! h
    have he : Disjoint a.val (sSup (range b)) := disjoint_sSup_iff.mpr (by
      rintro _ ⟨p,rfl⟩; exact disjoint_iff.mpr (h p))
    exact (hA.2 _ a.property).1 (by simpa [hcov] using he)
  choose p hp using pick
  let U (i : P) := {a : A | p a = i}
  have hB (i : P) : #(U i) ≤ d := by
    let f (a : U i) := a.val.val ⊓ b i
    have hn (a : U i) : f a ≠ ⊥ := by
      have he : p a.val = i := a.property
      simpa [f,he] using hp a.val
    have hd {a c : U i} (he : a ≠ c) : Disjoint (f a) (f c) :=
      (hA.1 a.val.property c.val.property (fun eq => he (Subtype.ext (Subtype.ext eq)))).mono
        inf_le_left inf_le_left
    have hinj : Injective f := by
      intro a c e
      by_contra ne
      have hh := hd ne
      rw [← e] at hh
      exact hn a (disjoint_self.mp hh)
    have hv : Below (b i) (range f) := by
      constructor
      · rintro _ ⟨a,rfl⟩ _ ⟨c,rfl⟩ e
        exact hd fun h => e (congrArg f h)
      · rintro _ ⟨a,rfl⟩
        exact ⟨hn a,inf_le_right⟩
    exact (mk_range_eq f hinj).ge.trans (hu i _ hv)
  have hh : (Set.univ : Set A) = ⋃ i, U i := by
    symm; exact Set.eq_univ_of_forall fun a => mem_iUnion.mpr ⟨p a,rfl⟩
  calc
    #A = #(⋃ i, U i) := by rw [← hh,mk_univ]
    _ ≤ _ := mk_iUnion_le_sum_mk
    _ ≤ sum (fun _ : P => d) := sum_le_sum _ _ hB
    _ = _ := sum_const' _ _

/-- Erdős–Tarski's singular cellularity theorem for complete Boolean algebras. -/
theorem singular_cellularity_bound {B : Type} [CompleteBooleanAlgebra B]
    (s : Cardinal.{0}) (hs : s.IsSingular)
    (hcc : ∀ U : Set B, U.Pairwise Disjoint → (∀ x ∈ U, x ≠ ⊥) → #U < s) :
    ∃ d < s, ∀ U : Set B, U.Pairwise Disjoint → (∀ x ∈ U, x ≠ ⊥) → #U ≤ d := by
  classical
  have cc (U : Set B) (h : Below ⊤ U) : #U < s :=
    hcc _ h.1 fun x hx => (h.2 x hx).1
  let small (x : B) := ∃ t < s, ∀ U, Below x U → #U ≤ t
  have mono {x y : B} (h : x ≤ y) : small y → small x := by
    rintro ⟨t,ht,hu⟩
    exact ⟨t,ht,fun U hh => hu U ⟨hh.1,fun z hz => ⟨(hh.2 z hz).1,((hh.2 z hz).2).trans h⟩⟩⟩
  let S := {x : B | small x}
  have dense : sSup S = ⊤ := by
    by_contra hh
    let q := (sSup S)ᶜ
    have hq : q ≠ ⊥ := by simpa [q] using hh
    have rich {x : B} (hx : x ≤ q) (hn : x ≠ ⊥) (t : Cardinal) (ht : t < s) :
        ∃ U, Below x U ∧ t < #U := by
      by_contra! hnU
      have hxs : x ∈ S := ⟨t,ht,hnU⟩
      exact hn (disjoint_self.mp (disjoint_compl_right.mono (le_sSup hxs) hx))
    let J := s.ord.cof.ord.ToType
    obtain ⟨r,hr,unbd⟩ := singular_scales s hs.aleph0_le hs.cof_ord_lt
    obtain ⟨V,hV,hsize⟩ := rich le_rfl hq s.ord.cof hs.cof_ord_lt
    obtain ⟨e⟩ := (le_def J V).mp (by simpa [J] using hsize.le)
    let b (j : J) := (e j).val
    have hd : Pairwise (fun i j => Disjoint (b i) (b j)) :=
      fun i j h => hV.1 (e i).property (e j).property
        (fun hh => h (e.injective (Subtype.ext hh)))
    choose U hU hcard using fun j => rich ((hV.2 _ (e j).property).2)
      ((hV.2 _ (e j).property).1) (r j) (hr j)
    have hu := union_below b hd U hU
    obtain ⟨j,hj⟩ := unbd _ (cc _ hu)
    exact hj.not_ge ((hcard j).le.trans (mk_le_mk_of_subset (subset_iUnion U j)))
  obtain ⟨D,hD,hb,hcov⟩ := disjoint_refinement_sup S
  have hd : Pairwise (fun i j : D => Disjoint i.val j.val) :=
    fun i j hij => hD i.property j.property (Subtype.coe_ne_coe.mpr hij)
  obtain ⟨d,hd',hdu⟩ := uniform_below s hs.aleph0_le hs.cof_ord_lt (fun i : D => i.val)
    hd cc fun p => by
      obtain ⟨b,h,hh⟩ := (hb _ p.property).2
      exact mono hh h
  refine ⟨#D * d,mul_lt_of_lt hs.aleph0_le (hcc _ hD fun x hx => (hb x hx).1) hd',?_⟩
  intro U hU hn
  apply cover_bound (fun i : D => i.val) _ d hdu _ ⟨hU,fun x hx => ⟨hn x hx,le_top⟩⟩
  simpa using hcov.trans dense

end TopologyByExample.ShelahWeight

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Hull
section _Consolidated_012

/-!
# Small complete Boolean subalgebras

Shelah, *Remarks on the numbers of ideals of Boolean algebra and open sets of
a topology*, §2.14. Close a set of generators under complements and joins whose
arities are below the chain condition. Well-founded trees bound the size of
this closure.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Ordinal

namespace TopologyByExample.ShelahWeight

/-- The operation symbols for generators, complementation and joins of arity below κ. -/
abbrev Symbol (G : Type) (κ : Cardinal) := Option (G ⊕ κ.ord.ToType)

/-- The type of inputs required at a node with a given operation symbol. -/
def arity (G : Type) (κ : Cardinal) : Symbol G κ → Type
  | none => Unit
  | some (.inl _) => Empty
  | some (.inr i) => Iio i

variable {B : Type} [CompleteBooleanAlgebra B] {G : Type}

/-- Interpret one operation with inputs already valued in the Boolean algebra. -/
noncomputable def interp (κ : Cardinal) (g : G → B) :
    (Σ s : Symbol G κ, arity G κ s → B) → B
  | ⟨none, v⟩ => (v ())ᶜ
  | ⟨some (.inl j), _⟩ => g j
  | ⟨some (.inr _), v⟩ => iSup v

/-- Evaluate a well-founded expression recursively at its generators. -/
noncomputable def eval (κ : Cardinal) (g : G → B) :=
  WType.elim B (interp κ g)

/-- The complete Boolean subalgebra closure of the generator family, presented
as values of well-founded expressions of varying arities. -/
noncomputable def hull (κ : Cardinal) (g : G → B) : Set B := range (eval κ g)

theorem gen_mem_hull (κ : Cardinal) (g : G → B) (j : G) : g j ∈ hull κ g :=
  ⟨⟨some (.inl j), Empty.elim⟩, rfl⟩

theorem compl_mem_hull {κ : Cardinal} {g : G → B} {x : B} (hx : x ∈ hull κ g) :
    xᶜ ∈ hull κ g := by
  obtain ⟨t, rfl⟩ := hx
  exact ⟨⟨none, fun _ ↦ t⟩, rfl⟩

private theorem arity_repr (κ : Cardinal.{0}) (T : Type) (hT : #T < κ) :
    ∃ i : κ.ord.ToType, Nonempty (Iio i ≃ T) := by
  let i := Ordinal.enum (α := κ.ord.ToType) (· < ·)
    ⟨(#T).ord, by simpa using (ord_lt_ord.mpr hT)⟩
  refine ⟨i, Cardinal.eq.mp ?_⟩
  change (Ordinal.typein LT.lt i).card = #T
  simp [i]

theorem iSup_mem_hull {κ : Cardinal} {g : G → B} {T : Type} (hT : #T < κ)
    (v : T → B) (hv : ∀ t, v t ∈ hull κ g) : iSup v ∈ hull κ g := by
  change ∀ t, ∃ w, eval κ g w = v t at hv
  choose w hw using hv
  obtain ⟨i, ⟨e⟩⟩ := arity_repr κ T hT
  refine ⟨⟨some (.inr i), fun j ↦ w (e j)⟩, ?_⟩
  change (⨆ j, eval κ g (w (e j))) = iSup v
  simpa only [hw] using e.iSup_comp (g := fun t ↦ eval κ g (w t))

/-- Under the indicated chain condition the hull is closed under *all* joins. -/
theorem sSup_mem_hull {κ : Cardinal} {g : G → B}
    (hc : ∀ D : Set B, D.Pairwise Disjoint → (∀ d ∈ D, d ≠ ⊥) → #D < κ)
    (S : Set B) (hS : S ⊆ hull κ g) : sSup S ∈ hull κ g := by
  obtain ⟨T, hT, hsmall, hsup⟩ := small_subfamily_sup κ hc S
  rw [← hsup, sSup_eq_iSup']
  exact iSup_mem_hull hsmall Subtype.val fun t ↦ hS (hT t.property)

/-- Cardinal bound for the hull of an arbitrary generator family. -/
theorem mk_hull_le (κ θ : Cardinal) (hθ : ℵ₀ ≤ θ) (hκ : ℵ₀ ≤ κ) (hκθ : κ ≤ θ)
    (hp : ∀ d < κ, θ ^ d ≤ θ) (g : G → B) (hg : #G ≤ θ) : #(hull κ g) ≤ θ := by
  apply Cardinal.mk_range_le.trans
  apply WType.cardinalMk_le_of_le
  apply (Cardinal.sum_le_mk_mul_iSup _).trans
  apply Cardinal.mul_le_of_le hθ
  · change #(Option (G ⊕ κ.ord.ToType)) ≤ θ
    simp only [mk_option, mk_sum, Cardinal.lift_id, mk_ord_toType]
    exact add_le_of_le hθ (add_le_of_le hθ hg hκθ) (one_lt_aleph0.le.trans hθ)
  · apply ciSup_le'
    intro s
    apply hp
    rcases s with _ | (j | i)
    · change #Unit < κ
      simpa using one_lt_aleph0.trans_le hκ
    · change #Empty < κ
      simpa using aleph0_pos.trans_le hκ
    · change #(Iio i) < κ
      simpa using Cardinal.mk_Iio_lt i (by simp)

/-- Induction on the expression defining a member of the generated hull. -/
theorem hull_induct {κ : Cardinal} {g : G → B} {A : Set B}
    (hg : ∀ i, g i ∈ A) (hn : ∀ b ∈ A, bᶜ ∈ A)
    (hs : ∀ (T : Type), #T < κ → ∀ f : T → B, (∀ t, f t ∈ A) → iSup f ∈ A) :
    hull κ g ⊆ A := by
  rintro _ ⟨t, rfl⟩
  induction t with
  | mk s v ih =>
    rcases s with _ | (i | i)
    · exact hn _ (ih ())
    · exact hg i
    · exact hs (Iio i) (by simpa using Cardinal.mk_Iio_lt i (by simp)) _ ih

/-- The hull also contains arbitrary infima of its members. -/
theorem sInf_mem_hull {κ : Cardinal} {g : G → B}
    (hc : ∀ D : Set B, D.Pairwise Disjoint → (∀ d ∈ D, d ≠ ⊥) → #D < κ)
    (S : Set B) (hS : S ⊆ hull κ g) : sInf S ∈ hull κ g := by
  have h : (sInf S)ᶜ ∈ hull κ g := by
    rw [compl_sInf']
    exact sSup_mem_hull hc _ (by rintro _ ⟨b, hb, rfl⟩; exact compl_mem_hull (hS hb))
  simpa using compl_mem_hull h

end TopologyByExample.ShelahWeight

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Powers
section _Consolidated_013

/-! # Binary strings of length below a regular cardinal

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order

namespace TopologyByExample.ShelahWeight

/-- Cantor's theorem implies κ ≤ 2^{<κ} for every cardinal κ. -/
theorem le_two_powerlt (κ : Cardinal) : κ ≤ 2 ^< κ := by
  by_contra! h
  exact ((Cardinal.cantor (2 ^< κ)).trans_le (le_powerlt 2 h)).false

/-- A function indexed by fewer than κ elements into the union of the binary
power sets of smaller ordinals only uses boundedly many lengths. -/
theorem powerlt_closed_of_regular {κ : Cardinal.{0}} (hκ : κ.IsRegular) (hω : ℵ₀ < κ) :
    ∀ d < κ, ((2 : Cardinal) ^< κ) ^ d ≤ 2 ^< κ := by
  classical
  intro d hd
  let I := κ.ord.ToType
  let F (i : I) := Set (Iio i)
  let A := Σ i, F i
  let H := (2 : Cardinal) ^< κ
  have hco : Order.cof I = κ := (Ordinal.cof_toType _).trans hκ.cof_ord
  have hcard (i : I) : #(Iio i) < κ := by simpa [I] using mk_Iio_lt i (by simp [I])
  have hHA : H ≤ #A := by
    apply powerlt_le.mpr
    intro e he
    let i : I := Ordinal.enum (α := I) (· < ·) ⟨e.ord, by simpa [I] using ord_lt_ord.mpr he⟩
    have hi : #(Iio i) = e := by
      change (Ordinal.typein LT.lt i).card = e
      simp [i]
    rw [← hi, ← Cardinal.mk_set]
    exact Cardinal.mk_le_of_injective
      (show Function.Injective (Sigma.mk i : F i → A) from sigma_mk_injective)
  have hωH := hω.le.trans (le_two_powerlt κ)
  let Q (i : I) := Σ j : Iio i, F j.val
  have hQ (i : I) : #(d.out → Q i) ≤ H := by
    let t := max ℵ₀ (#(Iio i))
    have hti : t < κ := max_lt hω (hcard i)
    have hQt : #(Q i) ≤ 2 ^ t := by
      rw [show #(Q i) = Cardinal.sum (fun j : Iio i ↦ #(F j.val)) from mk_sigma _]
      apply (sum_le_mk_mul_iSup _).trans
      apply Cardinal.mul_le_of_le ((le_max_left _ _).trans (Cardinal.cantor t).le)
        ((le_max_right _ _).trans (Cardinal.cantor t).le)
      apply ciSup_le'
      intro j
      rw [show #(F j.val) = 2 ^ #(Iio j.val) from mk_set]
      exact power_le_power_left two_ne_zero ((Cardinal.mk_le_mk_of_subset
        (Iio_subset_Iio j.property.le)).trans (le_max_right _ _))
    simp only [mk_arrow, lift_id, mk_out]
    apply (power_le_power_right hQt).trans
    rw [← power_mul]
    apply le_powerlt
    apply (mul_le_of_le (show ℵ₀ ≤ max t d from (le_max_left _ _).trans (le_max_left _ _))
      (le_max_left _ _) (le_max_right _ _)).trans_lt
    exact max_lt hti hd
  have bounded (f : d.out → A) : ∃ i : I, ∀ t, (f t).1 < i := by
    let g : d.out → I := fun t ↦ (f t).1
    have hn : ¬ IsCofinal (range g) := fun h ↦ hd.not_ge (hco ▸
      (Order.cof_le h).trans (by simpa using (Cardinal.mk_range_le (f := g))))
    obtain ⟨i, hi⟩ := not_isCofinal_iff.mp hn
    exact ⟨i, fun t ↦ hi _ (mem_range_self _)⟩
  choose b hb using bounded
  let code (f : d.out → A) : Σ i : I, d.out → Q i :=
    ⟨b f, fun t ↦ ⟨⟨(f t).1, hb f t⟩, (f t).2⟩⟩
  let decode (y : Σ i : I, d.out → Q i) (t : d.out) : A := ⟨(y.2 t).1.val, (y.2 t).2⟩
  have hinj : Function.Injective code := Function.LeftInverse.injective (g := decode) fun _ ↦ rfl
  apply (power_le_power_right hHA).trans
  calc
    #A ^ d = #(d.out → A) := by simp
    _ ≤ _ := Cardinal.mk_le_of_injective hinj
    _ = Cardinal.sum _ := mk_sigma _
    _ ≤ #I * H := (sum_le_mk_mul_iSup _).trans (mul_le_mul' le_rfl (ciSup_le' hQ))
    _ ≤ H := Cardinal.mul_le_of_le hωH (by simpa [I] using le_two_powerlt κ) le_rfl

end TopologyByExample.ShelahWeight

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Projection
section _Consolidated_014

/-!
# The upper and lower projections of a local pair of neighborhoods

At each stage of Shelah's §2.14, too few old regular opens are available to
form a basis. A nested pair at a point therefore leaves a gap between its
two projections to the old complete algebra.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal TopologicalSpace
open TopologyByExample.Cardinals

namespace TopologyByExample.ShelahWeight

variable {B : Type*} [CompleteLattice B]

/-- Least old upper bound for an element of a complete subalgebra. -/
noncomputable def upper (A : Set B) (u : B) := sInf {x | x ∈ A ∧ u ≤ x}

/-- Greatest old lower bound for an element of a complete subalgebra. -/
noncomputable def lower (A : Set B) (v : B) := sSup {x | x ∈ A ∧ x ≤ v}

theorem le_upper (A : Set B) (u : B) : u ≤ upper A u :=
  le_sInf fun _ h ↦ h.2

theorem lower_le (A : Set B) (v : B) : lower A v ≤ v :=
  sSup_le fun _ h ↦ h.2

theorem upper_le_of_mem {A : Set B} {u x : B} (hx : x ∈ A) (hu : u ≤ x) :
    upper A u ≤ x := sInf_le ⟨hx, hu⟩

theorem le_lower_of_mem {A : Set B} {v x : B} (hx : x ∈ A) (hv : x ≤ v) :
    x ≤ lower A v := le_sSup ⟨hx, hv⟩

variable {X : Type} [TopologicalSpace X] [LocallyCompactSpace X] [RegularSpace X]

private theorem compact_regular_between {x : X} {U : Set X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V : RegOpen X, x ∈ V.val ∧ closure V.val ⊆ U ∧ IsCompact (closure V.val) := by
  obtain ⟨O, hO, hxo, hcl, hK⟩ := exists_open_between_and_isCompact_closure
    isCompact_singleton ho (singleton_subset_iff.mpr hx)
  have hcl' : closure (RegOpen.reg O).val ⊆ closure O :=
    isClosed_closure.closure_subset_iff.mpr interior_subset
  exact ⟨RegOpen.reg O, RegOpen.subset_reg hO (singleton_subset_iff.mp hxo),
    hcl'.trans hcl, hK.of_isClosed_subset isClosed_closure hcl'⟩

/-- At every stage too small to be a base, there are two nested regular opens
whose projections leave a gap. The inner regular open has compact closure. -/
theorem exists_projection_gap (A : Set (RegOpen X)) (hsmall : max ℵ₀ #A < weight X)
    (hjoin : ∀ S ⊆ A, sSup S ∈ A) :
    ∃ u v : RegOpen X, IsCompact (closure u.val) ∧ closure u.val ⊆ v.val ∧
      ¬ upper A u ≤ lower A v := by
  classical
  by_contra! hn
  let basis := (fun V : RegOpen X ↦ V.val) '' A
  apply hsmall.not_ge
  apply (weight_le_of_isTopologicalBasis (B := basis) ?_).trans
  · exact max_le_max_left _ Cardinal.mk_image_le
  · apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨v, _, rfl⟩
      exact v.isOpen
    · intro x O hx hO
      obtain ⟨v, hxv, hvO, _⟩ := compact_regular_between hO hx
      obtain ⟨u, hxu, huv, hK⟩ := compact_regular_between v.isOpen hxv
      have hmem : lower A v ∈ A := hjoin _ fun _ h ↦ h.1
      refine ⟨(lower A v).val, ⟨_, hmem, rfl⟩, ?_, ?_⟩
      · exact (hn u v hK huv) (le_upper A u hxu)
      · exact fun _ hx ↦ hvO (subset_closure ((lower_le A v) hx))

end TopologyByExample.ShelahWeight

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Stages
section _Consolidated_015

/-!
# Recursion for Shelah's pairs of regular opens

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order
open TopologyByExample.Cardinals

namespace TopologyByExample.ShelahWeight

variable {B I : Type} [CompleteBooleanAlgebra B] [LinearOrder I]

/-- All coordinates of a family of pairs. -/
def coords {T : Type} (p : T → B × B) (i : T × Bool) := if i.2 then (p i.1).1 else (p i.1).2

/-- At index i the old algebra is generated by both entries of all earlier pairs. -/
noncomputable def past (κ : Cardinal) (p : I → B × B) (i : I) : Set B :=
  hull κ (coords (fun j : Iio i ↦ p j))

theorem first_mem_past (κ : Cardinal) (p : I → B × B) {i j : I} (h : i < j) :
    (p i).1 ∈ past κ p j := by
  exact gen_mem_hull κ (coords (fun k : Iio j ↦ p k)) (⟨i, h⟩, true)

theorem second_mem_past (κ : Cardinal) (p : I → B × B) {i j : I} (h : i < j) :
    (p i).2 ∈ past κ p j := by
  exact gen_mem_hull κ (coords (fun k : Iio j ↦ p k)) (⟨i, h⟩, false)

theorem past_mono (κ : Cardinal) (p : I → B × B) : Monotone (past κ p) := by
  intro i j hij
  apply hull_induct
  · rintro ⟨x, b⟩
    cases b
    · exact second_mem_past _ _ (x.property.trans_le hij)
    · exact first_mem_past _ _ (x.property.trans_le hij)
  · exact fun _ ↦ compl_mem_hull
  · exact fun _ ht ↦ iSup_mem_hull ht

/-- At a stage of cofinality at least κ, all old elements already appeared
before that stage. No equality of the cofinality to κ is needed. -/
theorem earlier_of_mem_past (κ : Cardinal) (hκ : ℵ₀ ≤ κ) (p : I → B × B) {i : I}
    (hi : κ ≤ Order.cof (Iio i)) {b : B} (hb : b ∈ past κ p i) :
    ∃ j < i, b ∈ past κ p j := by
  let A : Set B := {b | ∃ j < i, b ∈ past κ p j}
  have bound {T : Type} (ht : #T < κ) (f : T → Iio i) :
      ∃ j : Iio i, ∀ t, f t < j := by
    have hn : ¬ IsCofinal (range f) := fun h ↦
      (ht.trans_le hi).not_ge ((Order.cof_le h).trans mk_range_le)
    obtain ⟨j, hj⟩ := not_isCofinal_iff.mp hn
    exact ⟨j, fun t ↦ hj _ (mem_range_self t)⟩
  apply hull_induct (A := A) (g := coords (fun j : Iio i ↦ p j)) (κ := κ) ?_ ?_ ?_ hb
  · rintro ⟨x, b⟩
    obtain ⟨j, hj⟩ := bound (T := Unit) (by simpa using one_lt_aleph0.trans_le hκ) (fun _ ↦ x)
    refine ⟨j, j.property, ?_⟩
    cases b
    · exact second_mem_past _ _ (hj ())
    · exact first_mem_past _ _ (hj ())
  · rintro x ⟨j, hj, hx⟩
    exact ⟨j, hj, compl_mem_hull hx⟩
  · intro T ht f hf
    change ∀ t, ∃ j < i, f t ∈ past κ p j at hf
    choose j hj hm using hf
    obtain ⟨k, hk⟩ := bound ht fun t ↦ ⟨j t, hj t⟩
    exact ⟨k, k.property, iSup_mem_hull ht f fun t ↦ past_mono κ p (hk t).le (hm t)⟩

variable {X : Type} [TopologicalSpace X] [LocallyCompactSpace X] [RegularSpace X]

/-- Recursively choose a pair of relatively compactly nested regular opens with
a projection gap against the complete algebra generated at each earlier stage. -/
theorem exists_pairs [WellFoundedLT I] (κ : Cardinal) (hκ : ℵ₀ ≤ κ)
    (hc : ∀ D : Set (RegOpen X), D.Pairwise Disjoint → (∀ d ∈ D, d ≠ ⊥) → #D < κ)
    (hsmall : ∀ i : I, ∃ θ : Cardinal, κ ≤ θ ∧ #(Iio i) ≤ θ ∧
      (∀ d < κ, θ ^ d ≤ θ) ∧ θ < weight X) :
    ∃ p : I → RegOpen X × RegOpen X, ∀ i,
      IsCompact (closure (p i).1.val) ∧ closure (p i).1.val ⊆ (p i).2.val ∧
      ¬ upper (past κ p i) (p i).1 ≤ lower (past κ p i) (p i).2 := by
  classical
  let P (A : Set (RegOpen X)) (z : RegOpen X × RegOpen X) :=
    IsCompact (closure z.1.val) ∧ closure z.1.val ⊆ z.2.val ∧ ¬ upper A z.1 ≤ lower A z.2
  have step (i : I) (g : Iio i → RegOpen X × RegOpen X) : ∃ z, P (hull κ (coords g)) z := by
    obtain ⟨θ, hκθ, hiθ, hp, hθ⟩ := hsmall i
    have hω := hκ.trans hκθ
    have hsize : #(Iio i × Bool) ≤ θ := by
      simp only [mk_prod, Cardinal.lift_id, mk_fintype, Fintype.card_bool]
      exact Cardinal.mul_le_of_le hω hiθ ((natCast_lt_aleph0 (n := 2)).le.trans hω)
    obtain ⟨u, v, hh⟩ := exists_projection_gap (hull κ (coords g))
      ((max_le hω (mk_hull_le κ θ hω hκ hκθ hp _ hsize)).trans_lt hθ)
      (sSup_mem_hull hc)
    exact ⟨(u,v), hh⟩
  let pick (i : I) (g : ∀ j, j < i → RegOpen X × RegOpen X) :=
    (step i fun j ↦ g j j.property).choose
  let p := wellFounded_lt.fix pick
  refine ⟨p, fun i ↦ ?_⟩
  change P (past κ p i) (p i)
  have eqn : p i = pick i (fun j _ ↦ p j) := WellFounded.fix_eq ..
  conv_rhs => rw [eqn]
  exact (step i fun j ↦ p j).choose_spec

end TopologyByExample.ShelahWeight

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Stationary
section _Consolidated_016

/-!
# Pressing down the projections

The proof of stationarity generalizes the argument for ω₁ below ω₂ in
`TopologyByExample.Theorems.DowkerAlephTwo.Ordinals.isStationary_E`.
It uses Mathlib's club enumeration and pressing-down theorem.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order
open TopologyByExample.Cardinals

namespace TopologyByExample.ShelahWeight

open Ordinal in
/-- Below a regular μ, points of any prescribed infinite regular cofinality κ < μ
form a stationary set. -/
theorem stationary_cof (μ κ : Cardinal.{0}) (hμ : μ.IsRegular) (hκ : κ.IsRegular) (hlt : κ < μ) :
    IsStationary {i : μ.ord.ToType | Order.cof (Iio i) = κ} := by
  classical
  let I := μ.ord.ToType
  have hco : Order.cof I = μ := (Ordinal.cof_toType _).trans hμ.cof_ord
  let : IsRegularCardinalOrder I := ⟨by rw [hco, Ordinal.type_toType]⟩
  intro C hC
  let x : I := Ordinal.enum (α := I) (· < ·) ⟨κ.ord, by simpa [I] using ord_strictMono hlt⟩
  have hx : Order.cof (Iio x) = κ := by
    rw [Order.cof_Iio, Ordinal.typein_enum, hκ.cof_ord]
  let f := Subtype.val ∘ Order.enum C hC.isCofinal
  have hf := hC.isNormal_enum
  have hn : Nonempty (Iio x) := Order.cof_ne_zero_iff.mp (hx ▸ hκ.ne_zero)
  have hsup : IsLUB (Iio x) x := by
    refine ⟨fun a ha ↦ ha.le, fun a ha ↦ le_of_not_gt fun hax ↦ ?_⟩
    have ht : IsTop (⟨a, hax⟩ : Iio x) := fun z ↦ ha z.property
    have hc := Order.cof_eq_one_iff.mpr ⟨_, ht⟩
    exact (one_lt_aleph0.trans_le hκ.aleph0_le).ne' (hx.symm.trans hc)
  let g : Iio x → Iio (f x) := fun z ↦ ⟨f z, hf.strictMono z.property⟩
  have hg : StrictMono g := fun _ _ h ↦ hf.strictMono h
  have hcf : IsCofinal (range g) := by
    intro z
    obtain ⟨_, ⟨a, ha, rfl⟩, hz, _⟩ :=
      (hf.leftOrdContinuous (Set.nonempty_coe_sort.mp hn) hsup).exists_between z.property
    exact ⟨g ⟨a, ha⟩, mem_range_self _, hz.le⟩
  exact ⟨f x, (Order.cof_congr_of_strictMono hg hcf).symm.trans hx,
    (Order.enum C hC.isCofinal x).property⟩

/-- A value appearing strictly earlier in a chain whose stages are all small
is constant on a stationary subset of its stationary domain. -/
theorem stationary_constant_of_earlier {I B : Type} [LinearOrder I] [WellFoundedLT I]
    [IsRegularCardinalOrder I] {S : Set I} (hs : IsStationary S) (hco : Order.cof I ≠ ℵ₀)
    (C : I → Set B) (hc : ∀ i, #(C i) < Order.cof I) (f : I → B)
    (he : ∀ i ∈ S, ∃ j < i, f i ∈ C j) :
    ∃ b : B, IsStationary (S ∩ f ⁻¹' {b}) := by
  classical
  let r i := if hi : i ∈ S then (he i hi).choose else i
  have hr : ∀ i ∈ S, r i < i := fun i hi ↦ by
    simpa [r, hi] using (he i hi).choose_spec.1
  obtain ⟨j, hj⟩ := exists_isStationary_preimage_singleton hco hs hr
  let F (b : C j) := S ∩ f ⁻¹' {b.val}
  have hU : IsStationary (⋃ b, F b) := hj.mono (by
    rintro i ⟨hi, hij⟩
    have hij' : r i = j := hij
    have hm : f i ∈ C j := by simpa [← hij', r, hi] using (he i hi).choose_spec.2
    exact mem_iUnion.mpr ⟨⟨f i, hm⟩, hi, rfl⟩)
  obtain ⟨b, hb⟩ := (isStationary_iUnion_iff hco (by simpa using hc j)).mp hU
  exact ⟨b.val, hb⟩

end TopologyByExample.ShelahWeight

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Regular
section _Consolidated_017

/-! # The regular-cardinal case of Shelah's weight and spread argument

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order
open TopologyByExample.Cardinals

namespace TopologyByExample.ShelahWeight

variable {X : Type} [TopologicalSpace X] [LocallyCompactSpace X] [RegularSpace X]

/-- If μ is regular, μ ≤ w(X), and taking powers of exponent below the
regular chain-condition cardinal κ leaves cofinally many bounds below μ
unchanged, X has a discrete subspace of size at least μ. -/
theorem exists_discrete_of_regular (μ κ : Cardinal) (hμ : μ.IsRegular) (hκ : κ.IsRegular)
    (hlt : κ < μ) (hw : μ ≤ weight X)
    (hc : ∀ D : Set (RegOpen X), D.Pairwise Disjoint → (∀ d ∈ D, d ≠ ⊥) → #D < κ)
    (hpow : ∀ θ₀ < μ, ∃ θ < μ, κ ≤ θ ∧ θ₀ ≤ θ ∧ ∀ d < κ, θ ^ d ≤ θ) :
    ∃ D : Set X, IsDiscrete D ∧ μ ≤ #D := by
  classical
  let I := μ.ord.ToType
  have hco : Order.cof I = μ := (Ordinal.cof_toType _).trans hμ.cof_ord
  let : IsRegularCardinalOrder I := ⟨by rw [hco, Ordinal.type_toType]⟩
  have hs (i : I) := hpow (#(Iio i)) (by simpa [I] using mk_Iio_lt i (by simp [I]))
  obtain ⟨p, hp⟩ := exists_pairs (X := X) (I := I) κ hκ.aleph0_le hc (fun i ↦ by
    obtain ⟨θ, hθ, hκθ, hiθ, hclosed⟩ := hs i
    exact ⟨θ, hκθ, hiθ, hclosed, hθ.trans_le hw⟩)
  let C := past κ p
  let a (i : I) := upper (C i) (p i).1
  let b (i : I) := lower (C i) (p i).2
  have hcard (i : I) : #(C i) < Order.cof I := by
    obtain ⟨θ, hθ, hκθ, hiθ, hclosed⟩ := hs i
    rw [hco]
    apply lt_of_le_of_lt _ hθ
    apply mk_hull_le κ θ (hκ.aleph0_le.trans hκθ) hκ.aleph0_le hκθ hclosed
    simp only [mk_prod, Cardinal.lift_id, mk_fintype, Fintype.card_bool]
    exact Cardinal.mul_le_of_le (hκ.aleph0_le.trans hκθ) hiθ
      ((natCast_lt_aleph0 (n := 2)).le.trans (hκ.aleph0_le.trans hκθ))
  have ha (i : I) : a i ∈ C i := sInf_mem_hull hc _ fun _ h ↦ h.1
  have hb (i : I) : b i ∈ C i := sSup_mem_hull hc _ fun _ h ↦ h.1
  let E : Set I := {i | Order.cof (Iio i) = κ}
  have hE : IsStationary E := stationary_cof μ κ hμ hκ hlt
  have hω : Order.cof I ≠ ℵ₀ := by rw [hco]; exact (hκ.aleph0_le.trans_lt hlt).ne'
  obtain ⟨A, hA⟩ := stationary_constant_of_earlier hE hω C hcard a fun i hi ↦
    earlier_of_mem_past κ hκ.aleph0_le p (ge_of_eq hi) (ha i)
  obtain ⟨B, hB⟩ := stationary_constant_of_earlier hA hω C hcard b fun i hi ↦
    earlier_of_mem_past κ hκ.aleph0_le p (ge_of_eq hi.1) (hb i)
  let S := (E ∩ a ⁻¹' {A}) ∩ b ⁻¹' {B}
  have hS : IsStationary S := hB
  have hA' (i : S) : a i = A := i.property.1.2
  have hB' (i : S) : b i = B := i.property.2
  have hP : Projected (fun i : S ↦ C i) (fun i ↦ (p i).1) (fun i ↦ (p i).2) A B := by
    obtain ⟨i, hi⟩ := hS.nonempty
    let i₀ : S := ⟨i, hi⟩
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · rw [← hA' i₀, ← hB' i₀]
      exact (hp i).2.2
    · exact fun i ↦ hA' i ▸ ha i
    · exact fun i ↦ hB' i ▸ hb i
    · intro i x y hx hy
      rw [← sInf_pair]
      exact sInf_mem_hull hc _ (pair_subset hx hy)
    · exact fun _ ↦ compl_mem_hull
    · exact fun _ _ ↦ first_mem_past κ p
    · exact fun _ _ ↦ second_mem_past κ p
    · intro i x hx hx'
      rw [← hA' i]
      exact upper_le_of_mem hx hx'
    · intro i x hx hx'
      rw [← hB' i]
      exact le_lower_of_mem hx hx'
  obtain ⟨f, hf, hd⟩ := discrete_of_projected hP (fun i ↦ (hp i).1) fun i ↦ (hp i).2.1
  exact ⟨range f, hd, hco ▸ (Order.cof_le hS.isCofinal).trans (by
    simpa using (Cardinal.mk_range_eq_of_injective hf).ge)⟩

end TopologyByExample.ShelahWeight

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Endpoint
section _Consolidated_018

/-! # Consequences of regular extraction for the weight of a locally compact space

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order
open TopologyByExample.Cardinals

namespace TopologyByExample.ShelahWeight

variable {X : Type} [TopologicalSpace X]

/-- Picking one point in each member of a disjoint collection of nonempty regular
opens gives a discrete set with exactly the cardinality of that collection. -/
theorem discrete_of_antichain (U : Set (RegOpen X)) (hd : U.Pairwise Disjoint)
    (hn : ∀ u ∈ U, u ≠ ⊥) : ∃ D : Set X, IsDiscrete D ∧ #D = #U := by
  classical
  choose f hf using fun u : U ↦ Set.ne_empty_iff_nonempty.mp
    (RegOpen.eq_bot_iff'.not.mp (hn u u.property))
  have he (i j : U) (hij : i ≠ j) : f j ∉ i.val.val := by
    intro hj
    have hh := (hd i.property j.property (Subtype.coe_ne_coe.mpr hij)).eq_bot
    have hbot := RegOpen.eq_bot_iff'.mp hh
    exact (show f j ∈ (∅ : Set X) from hbot ▸ (show f j ∈ (i.val ⊓ j.val).val from ⟨hj,hf j⟩)).elim
  have hinj : Function.Injective f := by
    intro i j h
    by_contra hij
    exact he i j hij (h ▸ hf i)
  refine ⟨range f, ?_, Cardinal.mk_range_eq f hinj⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨i, rfl⟩
  refine ⟨i.val.val, i.val.isOpen, subset_antisymm ?_ (singleton_subset_iff.mpr
    ⟨hf i, mem_range_self _⟩)⟩
  rintro _ ⟨hx, j, rfl⟩
  by_cases hij : i = j
  · simp [hij]
  · exact (he i j hij hx).elim

variable [LocallyCompactSpace X] [RegularSpace X]

/-- A small-cellularity bound and a bound on the spread by 2^d imply that the
weight is bounded by 2^d as well. In particular this applies when d is the spread. -/
theorem weight_le_two_pow_of_bounds (d : Cardinal) (hd : ℵ₀ ≤ d)
    (hc : ∀ D : Set (RegOpen X), D.Pairwise Disjoint → (∀ a ∈ D, a ≠ ⊥) → #D ≤ d)
    (hs : ∀ D : Set X, IsDiscrete D → #D ≤ 2 ^ d) : weight X ≤ 2 ^ d := by
  by_contra! h
  have hω := hd.trans (Cardinal.cantor d).le
  let μ : Cardinal := Order.succ ((2 : Cardinal) ^ d)
  let κ := Order.succ d
  have hsκ : κ ≤ 2 ^ d := Order.succ_le_of_lt (Cardinal.cantor d)
  obtain ⟨D, hD, hμD⟩ := exists_discrete_of_regular (X := X) μ κ (isRegular_succ hω)
    (isRegular_succ hd) (hsκ.trans_lt (Order.lt_succ _)) (Order.succ_le_of_lt h)
    (fun U hU hn ↦ Order.lt_succ_of_le (hc U hU hn)) (fun b hb ↦ by
      refine ⟨2 ^ d, Order.lt_succ _, hsκ, Order.le_of_lt_succ hb, ?_⟩
      intro e he
      rw [← power_mul]
      exact power_le_power_left two_ne_zero (mul_le_of_le hd le_rfl (Order.le_of_lt_succ he)))
  exact (Order.lt_succ ((2 : Cardinal) ^ d)).not_ge (hμD.trans (hs D hD))

/-- The weight of a locally compact regular space is at most two to the power
of any infinite upper bound on the cardinalities of its discrete subsets. -/
theorem weight_le_two_pow (s : Cardinal) (hω : ℵ₀ ≤ s)
    (hs : ∀ D : Set X, IsDiscrete D → #D ≤ s) : weight X ≤ 2 ^ s := by
  refine weight_le_two_pow_of_bounds s hω (fun U hu hn ↦ ?_) fun D hd ↦
    (hs D hd).trans (Cardinal.cantor s).le
  obtain ⟨D, hd, he⟩ := discrete_of_antichain U hu hn
  exact he ▸ hs D hd

/-- If the infinite spread is attained on E, every discrete D satisfies
w(X)^|D| ≤ 2^|E|. -/
theorem weight_pow_le_of_attained (E : Set X) (hω : ℵ₀ ≤ #E)
    (hs : ∀ D : Set X, IsDiscrete D → #D ≤ #E) (D : Set X) (hd : IsDiscrete D) :
    weight X ^ #D ≤ 2 ^ #E := by
  apply (power_le_power_right (weight_le_two_pow #E hω hs)).trans
  rw [←power_mul]
  exact power_le_power_left two_ne_zero (mul_le_of_le hω le_rfl (hs D hd))

end TopologyByExample.ShelahWeight

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Bound
section _Consolidated_019

/-! # Reduction of the weight-power inequality to singular strong-limit spread attainment

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order
open TopologyByExample.Cardinals

namespace TopologyByExample.ShelahWeight

variable {X : Type} [TopologicalSpace X]

/-- Any discrete set has size at most the spread. -/
theorem mk_le_spread {D : Set X} (hd : IsDiscrete D) : #D ≤ spread X := by
  unfold spread
  refine (le_csSup (s := {κ : Cardinal | ∃ E : Set X, DiscreteTopology E ∧ #E = κ}) ?_
    ⟨D, isDiscrete_iff_discreteTopology.mp hd, rfl⟩).trans
    (le_max_right _ _)
  exact ⟨#X, by rintro _ ⟨E, _, rfl⟩; exact mk_set_le E⟩

variable [T2Space X] [Infinite X]

/-- Every cardinal strictly below the spread is bounded by a realized discrete size. -/
theorem discrete_cofinal {d : Cardinal} (h : d < spread X) :
    ∃ D : Set X, IsDiscrete D ∧ d ≤ #D := by
  by_cases hw : d ≤ ℵ₀
  · obtain ⟨D, hD, hd⟩ := exists_infinite_discreteTopology X
    exact ⟨D, isDiscrete_iff_discreteTopology.mpr hd, hw.trans (aleph0_le_mk_set.mpr hD)⟩
  by_contra! hn
  apply h.not_ge
  apply max_le (le_of_not_ge hw) (csSup_le ?_ ?_)
  · exact ⟨0, ∅, inferInstance, by simp⟩
  · rintro _ ⟨D, hd, rfl⟩
    exact (hn D (isDiscrete_iff_discreteTopology.mpr hd)).le

/-- The suprema of weight powers and of binary powers over discrete subspaces,
in the exact form needed for the open-set counting argument. -/
theorem weight_power_bound [LocallyCompactSpace X]
    (hSL : (spread X).IsSingular → (spread X).IsStrongLimit →
      ∃ E : Set X, IsDiscrete E ∧ spread X ≤ #E) :
    (⨆ D : {s : Set X // IsDiscrete s}, (weight X) ^ #D.val) ≤
      ⨆ E : {s : Set X // IsDiscrete s}, (2 : Cardinal) ^ #E.val := by
  classical
  let s := spread X
  let P := ⨆ E : {s : Set X // IsDiscrete s}, (2 : Cardinal) ^ #E.val
  have hωs : ℵ₀ ≤ s := aleph0_le_spread X
  have leP {E : Set X} (hE : IsDiscrete E) : (2 : Cardinal) ^ #E ≤ P :=
    le_ciSup bddAbove_of_small (⟨E, hE⟩ : {t : Set X // IsDiscrete t})
  by_cases hatt : ∃ E : Set X, IsDiscrete E ∧ s ≤ #E
  · obtain ⟨E, he, hsE⟩ := hatt
    exact ciSup_le' fun D ↦ (weight_pow_le_of_attained E (hωs.trans hsE)
      (fun F hf ↦ (mk_le_spread hf).trans hsE) D.val D.property).trans (leP he)
  have hds {D : Set X} (hd : IsDiscrete D) : #D < s :=
    lt_of_not_ge (fun h ↦ hatt ⟨D, hd, h⟩)
  have hcs (U : Set (RegOpen X)) (hu : U.Pairwise Disjoint) (hn : ∀ u ∈ U, u ≠ ⊥) : #U < s := by
    obtain ⟨D, hd, he⟩ := discrete_of_antichain U hu hn
    exact he ▸ hds hd
  have hω : ℵ₀ < s := by
    obtain ⟨D, hD, hd⟩ := exists_infinite_discreteTopology X
    exact (aleph0_le_mk_set.mpr hD).trans_lt (hds (isDiscrete_iff_discreteTopology.mpr hd))
  by_cases hr : s.IsRegular
  · let H := (2 : Cardinal) ^< s
    have hsH : s ≤ H := le_two_powerlt s
    have hp := powerlt_closed_of_regular hr hω
    have hw : weight X ≤ H := by
      by_contra! h
      obtain ⟨D, hd, hD⟩ := exists_discrete_of_regular (X := X) (succ H) s
        (isRegular_succ (hωs.trans hsH)) hr (hsH.trans_lt (lt_succ H)) (succ_le_of_lt h)
        hcs (fun θ hθ ↦ ⟨H, lt_succ _, hsH, le_of_lt_succ hθ, hp⟩)
      exact (hds hd).not_ge (hsH.trans ((le_succ H).trans hD))
    have hHP : H ≤ P := powerlt_le.mpr fun d hd ↦ by
      obtain ⟨D, hD, he⟩ := discrete_cofinal (X := X) hd
      exact (power_le_power_left two_ne_zero he).trans (leP hD)
    exact ciSup_le' fun D ↦ ((power_le_power_right hw).trans (hp _ (hds D.property))).trans hHP
  · have hs : s.IsSingular := ⟨hωs, fun h ↦ hr ⟨hωs, h.ge⟩⟩
    have hns : ¬ s.IsStrongPrelimit := fun hh ↦ hatt (hSL hs ⟨(aleph0_pos.trans_le hωs).ne', hh⟩)
    obtain ⟨t, hts, hst⟩ := not_isStrongPrelimit_iff.mp hns
    obtain ⟨c, hcs', hb⟩ := singular_cellularity_bound s hs hcs
    apply ciSup_le'
    intro D
    let d := max (max t c) (max ℵ₀ (#D.val))
    have hd : d < s := max_lt (max_lt hts hcs') (max_lt hω (hds D.property))
    obtain ⟨E, he, hdE⟩ := discrete_cofinal (X := X) hd
    have hcE : c ≤ #E := (le_max_right _ _).trans ((le_max_left _ _).trans hdE)
    have htE : t ≤ #E := (le_max_left _ _).trans ((le_max_left _ _).trans hdE)
    have hωE : ℵ₀ ≤ #E := (le_max_left _ _).trans ((le_max_right _ _).trans hdE)
    have hDE : #D.val ≤ #E := (le_max_right _ _).trans ((le_max_right _ _).trans hdE)
    have hsize := weight_le_two_pow_of_bounds (X := X) (#E) hωE
      (fun U hu hn ↦ (hb U hu hn).trans hcE)
      (fun F hf ↦ (hds hf).le.trans (hst.trans (power_le_power_left two_ne_zero htE)))
    apply (power_le_power_right hsize).trans
    rw [←power_mul]
    exact (power_le_power_left two_ne_zero (mul_le_of_le hωE le_rfl hDE)).trans (leP he)

end TopologyByExample.ShelahWeight

end

end _Consolidated_019
