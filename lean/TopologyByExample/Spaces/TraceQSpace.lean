/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.EverySubsetGDelta
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# A hyperconnected Q-space without a countable discrete cover

Code natural values on countable families of predicates. Close each
predicate in stages using those values. The countable representative
lemma from Balogh's diagonal construction finds a monochromatic pair
for each neighbourhood assignment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.TraceQSpace

open Cardinal hiding univ

/-- More than continuum many points. -/
def Point := Set (Set ℕ)

instance : Nontrivial Point :=
  ⟨(∅ : Set (Set ℕ)), (univ : Set (Set ℕ)), empty_ne_univ⟩

theorem card_point : #Point = 2 ^ 𝔠 := by rw [Point, mk_set, mk_set_nat]

theorem large : 𝔠 < #Point := card_point.symm ▸ cantor 𝔠

private abbrev Small (α : Type) := {s : Set α // s.Countable}

private abbrev Code := Small Point × Small (Small Point × ℕ)

private theorem small_upper {α : Type} (h : #α ≤ #Point) : #(Small α) ≤ #Point := by
  have hh := mk_bounded_set_le α ℵ₀
  trans #{s : Set α // #s ≤ ℵ₀}
  · exact mk_subtype_le_of_subset fun _ hs ↦ mk_le_aleph0_iff.mpr hs.to_subtype
  exact hh.trans <| (power_le_power_right
    (max_le h (aleph0_le_continuum.trans large.le))).trans_eq
      (by rw [card_point, ← power_mul, continuum_mul_aleph0])

private theorem product_upper {α β : Type} (ha : #α ≤ #Point) (hb : #β ≤ #Point) :
    #(α × β) ≤ #Point := by
  simp only [mk_prod, lift_id]
  exact (mul_le_mul' ha hb).trans_eq (mul_eq_self (aleph0_le_continuum.trans large.le))

private theorem exists_code : Nonempty ((Code × Point) ↪ Point) := by
  change #(Code × Point) ≤ #Point
  have hs := small_upper (α := Point) le_rfl
  exact product_upper (product_upper hs (small_upper
    (product_upper hs (mk_nat.le.trans (aleph0_le_continuum.trans large.le))))) le_rfl

private def trace (D : Small Point) (A : Set Point) : Small Point :=
  ⟨D.val ∩ A, D.property.mono inter_subset_left⟩

private theorem distinguish {P : Set (Set Point)} (hp : P.Countable) :
    ∃ d : Small Point, InjOn (trace d) P := by
  classical
  have sep (p : P × P) : ∃ x : Point, (x ∈ p.1.val ↔ x ∈ p.2.val) → p.1 = p.2 := by
    by_contra! h
    have he : p.1 = p.2 := Subtype.ext (Set.ext fun x ↦ (h x).1)
    exact (h (Classical.arbitrary _)).2 he
  choose x hx using sep
  have : Countable P := hp.to_subtype
  let d : Small Point := ⟨range x, countable_range _⟩
  refine ⟨d, fun A ha B hb he ↦ ?_⟩
  let p : P × P := (⟨A, ha⟩, ⟨B, hb⟩)
  have e := Set.ext_iff.mp (congrArg Subtype.val he) (x p)
  have hm : x p ∈ d.val := mem_range_self _
  change (x p ∈ d.val ∧ x p ∈ A) ↔ (x p ∈ d.val ∧ x p ∈ B) at e
  exact congrArg Subtype.val (hx p (by simpa only [hm, true_and] using e))

/-- Any countable pattern of natural values is attained away from any
set of at most continuum many exceptions. -/
theorem exists_table : ∃ g : Point → Set Point → ℕ,
    ∀ (P : Set (Set Point)) (_ : P.Countable) (v : Set Point → ℕ) (H : Set Point)
      (_ : #H ≤ 𝔠), ∃ y ∉ H, ∀ A ∈ P, g y A = v A := by
  classical
  let code := exists_code.some
  let read (k : Code) (A : Set Point) (n : ℕ) := (trace k.1 A, n) ∈ k.2.val
  let eval (k : Code) (A : Set Point) :=
    if h : ∃ n, read k A n then h.choose else 0
  let g (y : Point) (A : Set Point) :=
    if h : ∃ p, code p = y then eval h.choose.1 A else 0
  refine ⟨g, fun P hp v H hh ↦ ?_⟩
  obtain ⟨d, hd⟩ := distinguish hp
  let entry (A : Set Point) := (trace d A, v A)
  let k : Code := (d, ⟨entry '' P, hp.image _⟩)
  have hout : ∃ t, code (k, t) ∉ H := by
    by_contra! h
    let f (t : Point) : H := ⟨code (k, t), h t⟩
    have hi : Injective f := fun _ _ he ↦
      congrArg Prod.snd (code.injective (congrArg Subtype.val he))
    exact large.not_ge ((mk_le_of_injective hi).trans hh)
  obtain ⟨t, ht⟩ := hout
  refine ⟨code (k, t), ht, fun A ha ↦ ?_⟩
  have he : ∃ p, code p = code (k, t) := ⟨_, rfl⟩
  have hread : ∃ n, read k A n := ⟨v A, mem_image_of_mem entry ha⟩
  have hvalue {n : ℕ} (h : read k A n) : n = v A := by
    obtain ⟨B, hb, hB⟩ := h
    obtain rfl := hd hb ha (congrArg Prod.fst hB)
    exact (congrArg Prod.snd hB).symm
  change g (code (k, t)) A = v A
  simp only [g, dite_eq_left he, code.injective he.choose_spec, eval, dite_eq_left hread]
  exact hvalue hread.choose_spec

/-- The two kinds of column. -/
abbrev Tag := Point ⊕ Set Point

/-- All columns can be indexed by subsets. -/
theorem column_embedding : Nonempty (Tag ↪ Set Point) := by
  change #Tag ≤ #(Set Point)
  have h := mk_le_of_injective (singleton_injective : Injective fun p : Point ↦ ({p} : Set Point))
  rw [Tag, mk_sum, lift_id, lift_id]
  exact add_le_of_le (aleph0_le_continuum.trans (large.le.trans h)) h le_rfl

/-- Use independent columns for single points and arbitrary subsets. -/
def table (x : Point) (t : Tag) := exists_table.choose x (column_embedding.some t)

/-- The table permits arbitrary countable prescriptions. -/
theorem outside (P : Set Tag) (hp : P.Countable) (v : Tag → ℕ)
    (H : Set Point) (hh : #H ≤ 𝔠) : ∃ y ∉ H, ∀ A ∈ P, table y A = v A := by
  let e := column_embedding.some
  obtain ⟨y, hy, he⟩ := exists_table.choose_spec _ (hp.image e)
    (Function.extend e v (fun _ ↦ 0)) _ hh
  exact ⟨y, hy, fun t ht ↦ (he _ (mem_image_of_mem e ht)).trans
    (e.injective.extend_apply v (fun _ ↦ 0) t)⟩

/-- A test consists of a column and a natural bound. -/
abbrev Test := Tag × ℕ

/-- A point column tests the complement of a singleton. -/
def target : Tag → Set Point := Sum.elim (fun j ↦ {j}ᶜ) id

/-- Only subset columns use variable bounds. -/
def bound (p : Test) : ℕ := Sum.elim (fun _ ↦ 0) (fun _ ↦ p.2) p.1

/-- The closed part of a predicate up to a given bound. -/
def cut (p : Test) : Set Point := {x ∈ target p.1 | table x p.1 ≤ bound p}

/-- Delete finitely many cuts and a countable set. -/
def basic (T : Finset Test) (H : Set Point) : Set Point :=
  {x | x ∉ H ∧ ∀ p ∈ T, x ∉ cut p}

instance : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∃ T H, H.Countable ∧ x ∈ basic T H ∧ basic T H ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨∅, ∅, countable_empty, by simp [basic], subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    classical
    obtain ⟨T, H, hh, ht, hs⟩ := hu _ hx.1
    obtain ⟨S, K, hk, hw, hr⟩ := hv _ hx.2
    refine ⟨T ∪ S, H ∪ K, hh.union hk, ⟨not_or.mpr ⟨ht.1, hw.1⟩, fun p hp ↦ ?_⟩, ?_⟩
    · exact (Finset.mem_union.mp hp).elim (ht.2 p) (hw.2 p)
    exact fun y hy ↦ ⟨hs ⟨fun h ↦ hy.1 (.inl h), fun p hp ↦
      hy.2 p (Finset.mem_union_left _ hp)⟩, hr ⟨fun h ↦ hy.1 (.inr h),
        fun p hp ↦ hy.2 p (Finset.mem_union_right _ hp)⟩⟩
  isOpen_sUnion S hs := by
    rintro x ⟨U, hu, hx⟩
    obtain ⟨T, H, hh, ht, h⟩ := hs _ hu _ hx
    exact ⟨T, H, hh, ht, h.trans (subset_sUnion_of_mem hu)⟩

instance : CountableSetsClosed Point where
  out H hh := isOpen_compl_iff.mp fun _ hx ↦
    ⟨∅, H, hh, ⟨hx, by simp⟩, fun _ hy ↦ hy.1⟩

/-- All cuts are closed. -/
theorem cut_closed (p : Test) : IsClosed (cut p) := by
  classical
  refine isOpen_compl_iff.mp fun x hx ↦
    ⟨{p}, ∅, countable_empty, ⟨notMem_empty _, fun q hq ↦ ?_⟩, fun y hy ↦ ?_⟩
  · exact (Finset.mem_singleton.mp hq).symm ▸ hx
  exact hy.2 _ (Finset.mem_singleton_self _)

/-- Every subset is Gδ since its complement is the union of its cuts. -/
theorem everySubsetGDelta : EverySubsetGDelta Point := by
  intro A
  have he : A = ⋂ n, (cut (.inr Aᶜ, n))ᶜ := by
    ext x
    refine ⟨fun hx ↦ mem_iInter.mpr fun _ h ↦ h.1 hx, fun hx ↦ by_contra fun hn ↦ ?_⟩
    exact mem_iInter.mp hx (table x (.inr Aᶜ)) ⟨hn, le_rfl⟩
  rw [he]
  exact IsGδ.iInter_of_isOpen fun _ ↦ (cut_closed _).isOpen_compl

instance : PreirreducibleSpace Point := by
  classical
  apply (preirreducibleSpace_iff_open_dense Point).mpr
  rintro U hu ⟨x, hx⟩ y
  obtain ⟨T, H, hh, _, ht⟩ := hu _ hx
  refine mem_closure_iff.mpr fun V hv hy ↦ ?_
  obtain ⟨S, K, hk, _, hs⟩ := hv _ hy
  let P := T ∪ S
  let n := P.sup Prod.snd + 1
  obtain ⟨z, hz, he⟩ := outside _ (P.countable_toSet.image Prod.fst)
    (fun _ ↦ n) _ ((mk_le_aleph0_iff.mpr (hh.union hk).to_subtype).trans aleph0_le_continuum)
  have h (p : Test) (hp : p ∈ P) : z ∉ cut p := by
    intro hcut
    have hn : p.2 < n := Nat.lt_succ_of_le (Finset.le_sup (f := Prod.snd) hp)
    have hle : bound p ≤ p.2 := by rcases p with ⟨_ | _, _⟩ <;> simp [bound]
    exact hn.not_ge ((he _ (mem_image_of_mem _ hp)) ▸ hcut.2.trans hle)
  exact ⟨z, hs ⟨fun h ↦ hz (.inr h), fun p hp ↦ h p (Finset.mem_union_right _ hp)⟩,
    ht ⟨fun h ↦ hz (.inl h), fun p hp ↦ h p (Finset.mem_union_left _ hp)⟩⟩

/-- The distinguished open set of a point. -/
def cover (j : Point) := (cut (.inl j, 0))ᶜ

theorem cover_open (j : Point) : IsOpen (cover j) := (cut_closed _).isOpen_compl

theorem mem_cover (j : Point) : j ∈ cover j := fun h ↦ h.1 rfl

end TopologyByExample.TraceQSpace
