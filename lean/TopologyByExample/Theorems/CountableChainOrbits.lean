/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.CountableDenseLinearOrder
public import Mathlib.Order.UpperLower.CompleteLattice
public import Mathlib.Data.Set.Countable
public import Mathlib.Order.Interval.Set.UnorderedInterval
import Mathlib.Algebra.Order.Group.End
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Set.Infinite

/-!
# Orbits in countable linear orders with few automorphisms

If a countable linear order has only countably many automorphisms, then every orbit meets every
bounded interval between two of its points in a finite set.

An invariant convex equivalence relation with infinitely many nontrivial classes on one orbit
allows independent automorphisms on the classes, hence uncountably many in all. In the absence of
such relations, a dense orbit forces every orbit in its convex hull to be dense in it, and a
coloured form of Cantor's back-and-forth argument produces an automorphism outside any given
countable list.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Order

namespace TopologyByExample.CountableChain

universe u

/-! ### Coloured back-and-forth -/

section Coloured

variable {Q : Type u} [LinearOrder Q]

private theorem exists_coloured_between [Nonempty Q] [NoMinOrder Q] [NoMaxOrder Q] (r : Setoid Q)
    (hd : ∀ a b c, a < b → ∃ d, r c d ∧ a < d ∧ d < b) (lo hi : Finset Q)
    (h : ∀ x ∈ lo, ∀ y ∈ hi, x < y) (c z : Q) :
    ∃ d, r c d ∧ d ≠ z ∧ (∀ x ∈ lo, x < d) ∧ ∀ y ∈ hi, d < y := by
  have : DenselyOrdered Q := ⟨fun a b hab ↦ by
    obtain ⟨d, -, hd⟩ := hd a b a hab
    exact ⟨d, hd⟩⟩
  obtain ⟨m, hm, hm'⟩ := exists_between_finsets lo hi h
  obtain ⟨n, hn, hn'⟩ := exists_between_finsets {m} hi (by simpa using hm')
  have hmn : m < n := hn m (by simp)
  obtain ⟨d, hcd, hmd, hdn⟩ := hd m n c hmn
  obtain ⟨d', hcd', hdd', hdn'⟩ := hd d n c hdn
  by_cases hz : d = z
  · exact ⟨d', hcd', fun h ↦ hdd'.ne (hz.trans h.symm), fun x hx ↦ (hm x hx).trans
      (hmd.trans hdd'), fun y hy ↦ hdn'.trans (hn' y hy)⟩
  · exact ⟨d, hcd, hz, fun x hx ↦ (hm x hx).trans hmd, fun y hy ↦ hdn.trans (hn' y hy)⟩

/-- Finite partial isomorphisms preserving colours. -/
private abbrev ColouredIso (r : Setoid Q) :=
  {f : PartialIso Q Q // ∀ p ∈ f.val, r p.1 p.2}

private def ColouredIso.comm {r : Setoid Q} (f : ColouredIso r) : ColouredIso r :=
  ⟨f.val.comm, fun p hp ↦ by
    have hp' : p ∈ f.val.val.image (Equiv.prodComm Q Q) := hp
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hp'
    exact r.symm (f.property q hq)⟩

private theorem ColouredIso.mem_comm {r : Setoid Q} (f : ColouredIso r) (a b : Q) :
    (a, b) ∈ f.comm.val.val ↔ (b, a) ∈ f.val.val := by
  change (a, b) ∈ f.val.val.image (Equiv.prodComm Q Q) ↔ _
  simp

variable [Nonempty Q] [NoMinOrder Q] [NoMaxOrder Q] {r : Setoid Q}
  (hd : ∀ a b c, a < b → ∃ d, r c d ∧ a < d ∧ d < b)
include hd

private theorem ColouredIso.extend (f : ColouredIso r) (a z : Q) (ha : ∀ b, (a, b) ∉ f.val.val) :
    ∃ g : ColouredIso r, f ≤ g ∧ ∃ b, b ≠ z ∧ (a, b) ∈ g.val.val := by
  obtain ⟨b, hab, hbz, hlo, hhi⟩ := exists_coloured_between r hd
    ({p ∈ f.val.val | p.1 < a}.image Prod.snd) ({p ∈ f.val.val | a < p.1}.image Prod.snd) (by
      intro x hx y hy
      simp only [Finset.mem_image, Finset.mem_filter] at hx hy
      obtain ⟨p, ⟨hp, hpa⟩, rfl⟩ := hx
      obtain ⟨q, ⟨hq, haq⟩, rfl⟩ := hy
      exact (lt_iff_lt_of_cmp_eq_cmp (f.val.prop _ hp _ hq)).1 (hpa.trans haq)) a z
  have key : ∀ p ∈ f.val.val, cmp p.1 a = cmp p.2 b := by
    intro p hp
    rcases lt_trichotomy p.1 a with h | h | h
    · rw [cmp_eq_lt_iff _ _ |>.2 h, cmp_eq_lt_iff _ _ |>.2
        (hlo _ (Finset.mem_image_of_mem _ (Finset.mem_filter.2 ⟨hp, h⟩)))]
    · exact (ha p.2 (h ▸ hp)).elim
    · rw [cmp_eq_gt_iff _ _ |>.2 h, cmp_eq_gt_iff _ _ |>.2
        (hhi _ (Finset.mem_image_of_mem _ (Finset.mem_filter.2 ⟨hp, h⟩)))]
  refine ⟨⟨⟨insert (a, b) f.val.val, fun p hp q hq ↦ ?_⟩, fun p hp ↦ ?_⟩,
    Finset.subset_insert _ _, b, hbz, Finset.mem_insert_self _ _⟩
  · rw [Finset.mem_insert] at hp hq
    rcases hp with rfl | hp <;> rcases hq with rfl | hq
    · simp
    · rw [cmp_eq_cmp_symm]
      exact key _ hq
    · exact key _ hp
    · exact f.val.prop _ hp _ hq
  · rcases Finset.mem_insert.1 hp with rfl | hp
    exacts [hab, f.property p hp]

private theorem ColouredIso.total (f : ColouredIso r) (a : Q) :
    ∃ g : ColouredIso r, f ≤ g ∧ ∃ b, (a, b) ∈ g.val.val := by
  by_cases h : ∃ b, (a, b) ∈ f.val.val
  · exact ⟨f, le_rfl, h⟩
  · obtain ⟨g, hg, b, -, hb⟩ := f.extend hd a a (not_exists.1 h)
    exact ⟨g, hg, b, hb⟩

/-- In a countable order without endpoints in which every colour is dense, there is a
colour-preserving automorphism outside any given sequence of functions. -/
private theorem exists_coloured_orderIso [Countable Q] (F : ℕ → Q → Q) :
    ∃ φ : Q ≃o Q, (∀ q, r q (φ q)) ∧ ∀ n, ∃ q, φ q ≠ F n q := by
  cases nonempty_encodable Q
  let D : (Q ⊕ Q) ⊕ ℕ → Cofinal (ColouredIso r) := fun i ↦ match i with
    | .inl (.inl a) => ⟨{f | ∃ b, (a, b) ∈ f.val.val}, fun f ↦ by
        obtain ⟨g, hg, h⟩ := f.total hd a
        exact ⟨g, h, hg⟩⟩
    | .inl (.inr b) => ⟨{f | ∃ a, (a, b) ∈ f.val.val}, fun f ↦ by
        obtain ⟨g, hg, a, ha⟩ := f.comm.total hd b
        refine ⟨g.comm, ⟨a, (g.mem_comm a b).2 ha⟩, fun p hp ↦ ?_⟩
        exact (g.mem_comm p.1 p.2).2 (hg ((f.mem_comm p.2 p.1).2 hp))⟩
    | .inr n => ⟨{f | ∃ p ∈ f.val.val, p.2 ≠ F n p.1}, fun f ↦ by
        have : Infinite Q := NoMaxOrder.infinite
        obtain ⟨a, ha⟩ := Infinite.exists_notMem_finset (f.val.val.image Prod.fst)
        obtain ⟨g, hg, b, hb, hab⟩ := f.extend hd a (F n a)
          fun b hb ↦ ha (Finset.mem_image_of_mem Prod.fst hb)
        exact ⟨g, ⟨(a, b), hab, hb⟩, hg⟩⟩
  let p₀ : ColouredIso r := ⟨default, fun p hp ↦ (Finset.notMem_empty _ hp).elim⟩
  let I := idealOfCofinals p₀ D
  have hL (a : Q) : ∃ b, ∃ f ∈ I, (a, b) ∈ f.val.val := by
    obtain ⟨f, ⟨b, hb⟩, hf⟩ := cofinal_meets_idealOfCofinals p₀ D (.inl (.inl a))
    exact ⟨b, f, hf, hb⟩
  have hR (b : Q) : ∃ a, ∃ f ∈ I, (a, b) ∈ f.val.val := by
    obtain ⟨f, ⟨a, ha⟩, hf⟩ := cofinal_meets_idealOfCofinals p₀ D (.inl (.inr b))
    exact ⟨a, f, hf, ha⟩
  have compat {a b a' b' : Q} (h : ∃ f ∈ I, (a, b) ∈ f.val.val)
      (h' : ∃ f ∈ I, (a', b') ∈ f.val.val) :
      cmp a a' = cmp b b' := by
    obtain ⟨f, hf, h⟩ := h
    obtain ⟨g, hg, h'⟩ := h'
    obtain ⟨m, -, fm, gm⟩ := I.directed _ hf _ hg
    exact m.val.prop _ (fm h) _ (gm h')
  choose φ hφ using hL
  choose ψ hψ using hR
  refine ⟨OrderIso.ofCmpEqCmp φ ψ fun a b ↦ compat (hφ a) (hψ b), fun q ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨f, -, h⟩ := hφ q
    exact f.property _ h
  · obtain ⟨f, ⟨p, hp, hne⟩, hf⟩ := cofinal_meets_idealOfCofinals p₀ D (.inr n)
    refine ⟨p.1, fun h ↦ hne ?_⟩
    have := compat (hφ p.1) ⟨f, hf, hp⟩
    rw [cmp_self_eq_eq, eq_comm, cmp_eq_eq_iff] at this
    exact this.symm.trans h

end Coloured

variable {L : Type u} [LinearOrder L]

/-! ### Assembling automorphisms from convex pieces -/

/-- Automorphisms chosen on the fibres of a monotone map assemble to an automorphism. -/
theorem exists_glue {ι : Type*} [LinearOrder ι] {π : L → ι} (hπ : Monotone π) (ψ : ι ≃o ι)
    (e : ι → L ≃o L) (he : ∀ i x, π (e i x) = ψ i ↔ π x = i) :
    ∃ Φ : L ≃o L, ∀ x, Φ x = e (π x) x := by
  have mono : StrictMono fun x ↦ e (π x) x := fun x y hxy ↦ by
    rcases (hπ hxy.le).eq_or_lt with h | h
    · simpa [h] using hxy
    · refine hπ.reflect_lt ?_
      simp only [(he _ _).2 rfl]
      exact ψ.strictMono h
  refine ⟨mono.orderIsoOfSurjective _ fun y ↦ ?_, fun x ↦ rfl⟩
  refine ⟨(e (ψ.symm (π y))).symm y, ?_⟩
  have : π ((e (ψ.symm (π y))).symm y) = ψ.symm (π y) := (he _ _).1 (by simp)
  simp [this]

/-- Independent nontrivial automorphisms on infinitely many convex pieces give uncountably many
automorphisms. -/
theorem not_countable_of_infinite_pieces {ι : Type*} [LinearOrder ι] {π : L → ι} (hπ : Monotone π)
    {J : Set ι} (hJ : J.Infinite)
    (h : ∀ i ∈ J, ∃ g : L ≃o L, (∀ x, π (g x) = i ↔ π x = i) ∧ ∃ x, π x = i ∧ g x ≠ x) :
    ¬Countable (L ≃o L) := by
  classical
  intro hc
  choose g hg x hx hgx using h
  have key (s : Set J) : ∃ Φ : L ≃o L, ∀ y, Φ y =
      (if h : π y ∈ J then if (⟨π y, h⟩ : J) ∈ s then g (π y) h y else y else y) := by
    obtain ⟨Φ, hΦ⟩ := exists_glue hπ (OrderIso.refl ι)
      (fun i ↦ if h : i ∈ J then if (⟨i, h⟩ : J) ∈ s then g i h else OrderIso.refl L
        else OrderIso.refl L) (fun i y ↦ by
          split_ifs with h₁ h₂
          · exact hg i h₁ y
          · rfl
          · rfl)
    refine ⟨Φ, fun y ↦ ?_⟩
    rw [hΦ]
    split_ifs <;> rfl
  choose Φ hΦ using key
  have inj : Function.Injective Φ := fun s t hst ↦ by
    ext ⟨i, hi⟩
    have hs := hΦ s (x i hi)
    have ht := hΦ t (x i hi)
    rw [← hst] at ht
    have := hs.symm.trans ht
    simp only [hx i hi, hi, dite_true] at this
    split_ifs at this with h₁ h₂ h₂
    · exact iff_of_true h₁ h₂
    · exact (hgx i hi this).elim
    · exact (hgx i hi this.symm).elim
    · exact iff_of_false h₁ h₂
  have := hJ.to_subtype
  have := inj.countable
  obtain ⟨f, hf⟩ := exists_injective_nat (Set J)
  exact Function.cantor_injective (fun s ↦ Infinite.natEmbedding J (f s))
    ((Infinite.natEmbedding J).injective.comp hf)

/-- The quotient of a linear order by a convex equivalence relation, as a monotone map. -/
theorem exists_monotone_quotient [Countable L] (s : Setoid L)
    (hs : ∀ a b c, a ≤ b → b ≤ c → s a c → s a b) :
    ∃ (ι : Type u) (_ : LinearOrder ι) (_ : Countable ι) (π : L → ι),
      Monotone π ∧ Function.Surjective π ∧ ∀ x y, π x = π y ↔ s x y := by
  classical
  let f (x : L) : LowerSet L := ⟨{z | z ≤ x ∨ s z x}, fun a b hba ha ↦ by
    rcases ha with ha | ha
    · exact .inl (hba.trans ha)
    · rcases le_total b x with h | h
      · exact .inl h
      · exact .inr (s.trans (s.symm (hs x b a h hba (s.symm ha))) (s.refl x))⟩
  have hf (x y : L) : f x = f y ↔ s x y := by
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · have hx : x ∈ f y := h ▸ (.inl le_rfl : x ∈ f x)
      have hy : y ∈ f x := h ▸ (.inl le_rfl : y ∈ f y)
      rcases hx with hx | hx
      · rcases hy with hy | hy
        · exact le_antisymm hx hy ▸ s.refl _
        · exact s.symm hy
      · exact hx
    · have (a b : L) (h : s a b) (z : L) (hz : z ∈ f a) : z ∈ f b := by
        rcases hz with hz | hz
        · rcases le_total z b with h' | h'
          · exact .inl h'
          · exact .inr (s.symm (hs b z a h' hz (s.symm h)))
        · exact .inr (s.trans hz h)
      exact LowerSet.ext (Set.ext fun z ↦ ⟨this x y h z, this y x (s.symm h) z⟩)
  have hmono : Monotone f := fun a b hab z hz ↦ by
    rcases hz with hz | hz
    · exact .inl (hz.trans hab)
    · rcases le_total z b with h | h
      · exact .inl h
      · exact .inr (s.trans hz (hs a b z hab h (s.symm hz)))
  exact ⟨range f, inferInstance, (countable_range f).to_subtype, rangeFactorization f,
    fun a b h ↦ hmono h, rangeFactorization_surjective,
    fun x y ↦ by rw [← hf]; exact Subtype.ext_iff⟩

/-- An automorphism of a convex subset extends by the identity. -/
theorem exists_extension {K : Set L} (hK : K.OrdConnected) (ψ : K ≃o K) :
    ∃ Ψ : L ≃o L, (∀ k : K, Ψ k = ψ k) ∧ ∀ x ∉ K, Ψ x = x := by
  classical
  let f (x : L) : L := if h : x ∈ K then ψ ⟨x, h⟩ else x
  have hf (x : L) (h : x ∈ K) : f x = ψ ⟨x, h⟩ := dite_eq_left h
  have hf' (x : L) (h : x ∉ K) : f x = x := dite_eq_right h
  have mono : StrictMono f := fun x y hxy ↦ by
    by_cases hx : x ∈ K <;> by_cases hy : y ∈ K
    · rw [hf x hx, hf y hy]
      exact ψ.strictMono hxy
    · rw [hf x hx, hf' y hy]
      by_contra h
      exact hy (hK.out hx (ψ ⟨x, hx⟩).property ⟨hxy.le, not_lt.1 h⟩)
    · rw [hf' x hx, hf y hy]
      by_contra h
      exact hx (hK.out (ψ ⟨y, hy⟩).property hy ⟨not_lt.1 h, hxy.le⟩)
    · rwa [hf' x hx, hf' y hy]
  refine ⟨mono.orderIsoOfSurjective _ fun y ↦ ?_, fun k ↦ hf k k.property, hf'⟩
  by_cases hy : y ∈ K
  · exact ⟨ψ.symm ⟨y, hy⟩, by rw [hf _ (ψ.symm ⟨y, hy⟩).property]; simp⟩
  · exact ⟨y, hf' y hy⟩

/-! ### Orbits -/

/-- The orbit of a point under the automorphisms of a linear order. -/
@[expose] def orbit (x : L) : Set L := {y | ∃ g : L ≃o L, g x = y}

theorem mem_orbit_self (x : L) : x ∈ orbit x := ⟨1, rfl⟩

theorem apply_mem_orbit {x y : L} (g : L ≃o L) : g y ∈ orbit x ↔ y ∈ orbit x := by
  refine ⟨fun ⟨h, hh⟩ ↦ ⟨h.trans g.symm, by simp [hh]⟩, fun ⟨h, hh⟩ ↦ ⟨h.trans g, by simp [hh]⟩⟩

private theorem image_uIcc (g : L ≃o L) (a b : L) : g '' uIcc a b = uIcc (g a) (g b) := by
  simp [uIcc, g.map_inf, g.map_sup]

private theorem image_orbit_inter (g : L ≃o L) (x a b : L) :
    g '' (orbit x ∩ uIcc a b) = orbit x ∩ uIcc (g a) (g b) := by
  rw [image_inter g.injective, image_uIcc]
  congr 1
  ext y
  exact ⟨fun ⟨z, hz, h⟩ ↦ h ▸ (apply_mem_orbit g).2 hz,
    fun h ↦ ⟨g.symm y, (apply_mem_orbit g.symm).2 h, by simp⟩⟩

private theorem finite_iff (g : L ≃o L) (x a b : L) :
    (orbit x ∩ uIcc (g a) (g b)).Finite ↔ (orbit x ∩ uIcc a b).Finite := by
  rw [← image_orbit_inter, finite_image_iff g.injective.injOn]

/-- Two points are close if only finitely many points of the orbit lie between them. -/
private def closeSetoid (x : L) : Setoid L where
  r a b := (orbit x ∩ uIcc a b).Finite
  iseqv :=
    ⟨fun a ↦ (finite_singleton a).subset (by simp), fun h ↦ by rwa [uIcc_comm],
     fun h h' ↦ (h.union h').subset (by
      rw [← inter_union_distrib_left]
      exact inter_subset_inter_right _ uIcc_subset_uIcc_union_uIcc)⟩

/-- Two points are close if they are equal or no point of the orbit lies between them. -/
private def missSetoid (y : L) : Setoid L where
  r a b := a = b ∨ Disjoint (orbit y) (uIcc a b)
  iseqv :=
    ⟨fun a ↦ .inl rfl, fun h ↦ by rwa [uIcc_comm, eq_comm], fun {a b c} h h' ↦ by
      rcases h with rfl | h
      · exact h'
      rcases h' with rfl | h'
      · exact .inr h
      · exact .inr ((h.union_right h').mono_right uIcc_subset_uIcc_union_uIcc)⟩

variable [Countable L] [Countable (L ≃o L)]

/-- An invariant convex equivalence relation is trivial or total on an orbit. -/
private theorem blocks (s : Setoid L) (hs : ∀ a b c, a ≤ b → b ≤ c → s a c → s a b)
    (inv : ∀ (g : L ≃o L) a b, s (g a) (g b) ↔ s a b) {x : L} {g h : L ≃o L}
    (hg : s x (g x)) (hgx : g x ≠ x) : s x (h x) := by
  by_contra hh
  wlog hlt : x < h x generalizing h
  · refine this (h := h.symm) (fun h' ↦ hh ?_) ?_
    · have := (inv h _ _).2 h'
      rw [h.apply_symm_apply] at this
      exact s.symm this
    · refine lt_of_le_of_ne ?_ fun h' ↦ hh ?_
      · rw [← h.le_iff_le, h.apply_symm_apply]
        exact not_lt.1 hlt
      · rw [show h x = x by rw [h', h.apply_symm_apply, ← h']]
        exact s.refl x
  obtain ⟨ι, _, _, π, hπ, -, hπs⟩ := exists_monotone_quotient s hs
  refine not_countable_of_infinite_pieces hπ (J := range fun k : L ≃o L ↦ π (k x)) ?_ ?_
    inferInstance
  · have : StrictMono fun n : ℕ ↦ π ((h ^ n) x) := strictMono_nat_of_lt_succ fun n ↦ by
      refine lt_of_le_of_ne (hπ ?_) fun he ↦ hh ?_
      · rw [pow_succ]
        exact (h ^ n).monotone hlt.le
      · rw [hπs, pow_succ] at he
        exact (inv (h ^ n) _ _).1 he
    refine (infinite_range_of_injective this.injective).mono ?_
    rintro _ ⟨n, rfl⟩
    exact ⟨h ^ n, rfl⟩
  · rintro _ ⟨k, rfl⟩
    refine ⟨(k.symm.trans g).trans k, fun w ↦ ?_, k x, rfl, by simpa using hgx⟩
    have e : s ((k.symm.trans g).trans k w) (k x) ↔ s w (k x) := by
      have h₁ : s ((k.symm.trans g).trans k w) (k x) ↔ s (g (k.symm w)) x := inv k _ _
      have h₂ : s w (k x) ↔ s (k.symm w) x := by simpa using inv k (k.symm w) x
      rw [h₁, h₂, ← inv g (k.symm w) x]
      exact ⟨fun h ↦ s.trans h hg, fun h ↦ s.trans h (s.symm hg)⟩
    rw [hπs, hπs, e]

private theorem finite_of_cofinal {x : L} (lo : ∀ y, ∃ a ∈ orbit x, a < y)
    (hi : ∀ y, ∃ a ∈ orbit x, y < a) {y : L} (hy : y ∈ orbit x) :
    (orbit x ∩ uIcc x y).Finite := by
  let c := closeSetoid x
  have cconv : ∀ a b d, a ≤ b → b ≤ d → c a d → c a b := fun a b d hab hbd h ↦
    h.subset (inter_subset_inter_right _ (by
      rw [uIcc_of_le hab, uIcc_of_le (hab.trans hbd)]
      exact Icc_subset_Icc_right hbd))
  have cinv (g : L ≃o L) (a b : L) : c (g a) (g b) ↔ c a b := finite_iff g x a b
  by_contra hfin
  -- Distinct points of the orbit have infinitely many points of the orbit between them.
  have far {a b : L} (ha : a ∈ orbit x) (hb : b ∈ orbit x) (hab : a ≠ b) : ¬c a b := by
    intro h
    obtain ⟨k, rfl⟩ := ha
    obtain ⟨g, rfl⟩ := hb
    obtain ⟨h', rfl⟩ := hy
    refine hfin (blocks c cconv cinv (g := g.trans k.symm) (h := h') ?_ ?_)
    · exact (cinv k _ _).1 (by simpa using h)
    · intro h''
      exact hab (by simpa using congrArg k h''.symm)
  have dense {a b : L} (ha : a ∈ orbit x) (hb : b ∈ orbit x) (hab : a < b) :
      ∃ d ∈ orbit x, a < d ∧ d < b := by
    by_contra! h
    refine far ha hb hab.ne ((finite_singleton b).insert a |>.subset ?_)
    rintro d ⟨hd, hd'⟩
    rw [uIcc_of_le hab.le] at hd'
    rcases hd'.1.eq_or_lt with h' | h'
    · exact .inl h'.symm
    · exact .inr (le_antisymm hd'.2 (h d hd h'))
  -- Every orbit is dense in this one.
  have hit (z : L) {a b : L} (ha : a ∈ orbit x) (hb : b ∈ orbit x) (hab : a < b) :
      ∃ d ∈ orbit z, a < d ∧ d < b := by
    obtain ⟨a', ha', haa', ha'b⟩ := dense ha hb hab
    obtain ⟨b', hb', hab', hb'b⟩ := dense ha' hb ha'b
    by_contra! h
    let m := missSetoid z
    have hm : m a' b' := .inr (Set.disjoint_left.2 fun d hd hd' ↦ by
      rw [uIcc_of_le hab'.le] at hd'
      exact absurd (h d hd (haa'.trans_le hd'.1)) (not_le.2 (hd'.2.trans_lt hb'b)))
    have mconv : ∀ a b d, a ≤ b → b ≤ d → m a d → m a b := fun a b d hab hbd h ↦ by
      rcases h with rfl | h
      · exact .inl (le_antisymm hab hbd)
      · refine .inr (h.mono_right ?_)
        rw [uIcc_of_le hab, uIcc_of_le (hab.trans hbd)]
        exact Icc_subset_Icc_right hbd
    have minv (g : L ≃o L) (a b : L) : m (g a) (g b) ↔ m a b := by
      refine or_congr g.injective.eq_iff ?_
      rw [← image_uIcc, Set.disjoint_left, Set.disjoint_left]
      refine ⟨fun h d hd hd' ↦ h ((apply_mem_orbit g).2 hd) (mem_image_of_mem g hd'), ?_⟩
      rintro h _ hd ⟨d, hd', rfl⟩
      exact h ((apply_mem_orbit g).1 hd) hd'
    obtain ⟨k, rfl⟩ := ha'
    obtain ⟨g, rfl⟩ := hb'
    have all (h' : L ≃o L) : m x (h' x) := by
      refine blocks m mconv minv (g := g.trans k.symm) ((minv k _ _).1 (by simpa using hm)) ?_
      intro h''
      exact hab'.ne (by simpa using congrArg k h''.symm)
    obtain ⟨_, ⟨u, rfl⟩, hu⟩ := lo z
    obtain ⟨_, ⟨v, rfl⟩, hv⟩ := hi z
    rcases m.trans (m.symm (all u)) (all v) with h' | h'
    · exact absurd (hu.trans hv) (by rw [h']; exact lt_irrefl _)
    · refine Set.disjoint_left.1 h' (mem_orbit_self z) ?_
      rw [uIcc_of_le (hu.trans hv).le]
      exact ⟨hu.le, hv.le⟩
  obtain ⟨Q, _, _, π, hπ, hsurj, hπc⟩ := exists_monotone_quotient c cconv
  have lt_of {a b u v : L} (hu : u ∈ orbit x) (hv : v ∈ orbit x) (huv : u < v) (hau : a ≤ u)
      (hvb : v ≤ b) : π a < π b := by
    refine lt_of_le_of_ne (hπ (hau.trans (huv.le.trans hvb))) fun h ↦ far hu hv huv.ne ?_
    refine ((hπc _ _).1 h).subset (inter_subset_inter_right _ ?_)
    rw [uIcc_of_le huv.le, uIcc_of_le (hau.trans (huv.le.trans hvb))]
    exact Icc_subset_Icc hau hvb
  have : Nonempty Q := ⟨π x⟩
  have : NoMinOrder Q := ⟨fun q ↦ by
    obtain ⟨y, rfl⟩ := hsurj q
    obtain ⟨a, ha, hay⟩ := lo y
    obtain ⟨b, hb, hba⟩ := lo a
    exact ⟨π b, lt_of hb ha hba le_rfl hay.le⟩⟩
  have : NoMaxOrder Q := ⟨fun q ↦ by
    obtain ⟨y, rfl⟩ := hsurj q
    obtain ⟨a, ha, hay⟩ := hi y
    obtain ⟨b, hb, hba⟩ := hi a
    exact ⟨π b, lt_of ha hb hba hay.le le_rfl⟩⟩
  have πinv (g : L ≃o L) {a b : L} : π (g a) = π (g b) ↔ π a = π b := by
    rw [hπc, hπc, cinv]
  let r : Setoid Q :=
    { r := fun p q ↦ ∃ (g : L ≃o L) (y : L), π y = p ∧ π (g y) = q
      iseqv := ⟨fun q ↦ by
          obtain ⟨y, rfl⟩ := hsurj q
          exact ⟨1, y, rfl, rfl⟩,
        fun ⟨g, y, h, h'⟩ ↦ ⟨g.symm, g y, h', by simpa using h⟩,
        fun ⟨g, y, h, h'⟩ ⟨k, z, i, i'⟩ ↦ ⟨g.trans k, y, h, by
          rw [← i']
          exact (πinv k).2 (h'.trans i.symm)⟩⟩ }
  have colour : ∀ p q s : Q, p < q → ∃ d, r s d ∧ p < d ∧ d < q := by
    intro p q s hpq
    obtain ⟨a, rfl⟩ := hsurj p
    obtain ⟨b, rfl⟩ := hsurj q
    obtain ⟨z, rfl⟩ := hsurj s
    have hab : a < b := hπ.reflect_lt hpq
    have inf : (orbit x ∩ uIcc a b).Infinite := fun h ↦ hpq.ne ((hπc _ _).2 h)
    obtain ⟨u, hu, v, hv, huv⟩ := inf.nontrivial.exists_lt
    rw [uIcc_of_le hab.le] at hu hv
    obtain ⟨u', hu', huu', hu'v⟩ := dense hu.1 hv.1 huv
    obtain ⟨v', hv', huv', hv'v⟩ := dense hu' hv.1 hu'v
    obtain ⟨_, ⟨g, rfl⟩, h₁, h₂⟩ := hit z hu' hv' huv'
    exact ⟨π (g z), ⟨g, z, rfl, rfl⟩, lt_of hu.1 hu' huu' hu.2.1 h₁.le,
      lt_of hv' hv.1 hv'v h₂.le hv.2.2⟩
  obtain ⟨F, hF⟩ := exists_surjective_nat (L ≃o L)
  obtain ⟨φ, hφ, hne⟩ := exists_coloured_orderIso colour
    fun n q ↦ π (F n (Function.surjInv hsurj q))
  choose e y hy hey using hφ
  obtain ⟨Φ, hΦ⟩ := exists_glue hπ φ e fun i z ↦ by
    rw [← hey i, πinv, hy i]
  obtain ⟨n, rfl⟩ := hF Φ
  obtain ⟨q, hq⟩ := hne n
  apply hq
  have hs := Function.surjInv_eq hsurj q
  rw [hΦ, hs, ← hey q, πinv, hy q, hs]

/-- In a countable linear order with countably many automorphisms, only finitely many points of an
orbit lie between two of its points. -/
theorem finite_orbit_inter_uIcc {x a b : L} (ha : a ∈ orbit x) (hb : b ∈ orbit x) :
    (orbit x ∩ uIcc a b).Finite := by
  suffices H : ∀ y ∈ orbit x, (orbit x ∩ uIcc x y).Finite from
    (closeSetoid x).trans ((closeSetoid x).symm (H a ha)) (H b hb)
  intro y hy
  obtain ⟨g, rfl⟩ := hy
  by_cases hfix : g x = x
  · rw [hfix]
    exact (closeSetoid x).refl x
  let K : Set L := {y | (∃ a ∈ orbit x, a < y) ∧ ∃ b ∈ orbit x, y < b}
  have hK : K.OrdConnected := ⟨fun u hu v hv w hw ↦
    ⟨hu.1.imp fun _ h ↦ ⟨h.1, h.2.trans_le hw.1⟩, hv.2.imp fun _ h ↦ ⟨h.1, hw.2.trans_lt h.2⟩⟩⟩
  have hinv (k : L ≃o L) (y : L) (h : y ∈ K) : k y ∈ K := by
    obtain ⟨⟨a, ha, hay⟩, b, hb, hyb⟩ := h
    exact ⟨⟨k a, (apply_mem_orbit k).2 ha, k.strictMono hay⟩,
      k b, (apply_mem_orbit k).2 hb, k.strictMono hyb⟩
  have hx : x ∈ K := by
    have m (k : L ≃o L) : k x ∈ orbit x := ⟨k, rfl⟩
    rcases lt_or_gt_of_ne hfix with h | h
    · exact ⟨⟨_, m g, h⟩, g.symm x, m _, by rwa [← g.lt_iff_lt, g.apply_symm_apply]⟩
    · exact ⟨⟨g.symm x, m _, by rwa [← g.lt_iff_lt, g.apply_symm_apply]⟩, _, m g, h⟩
  let res (k : L ≃o L) : K ≃o K :=
    { toFun := fun y ↦ ⟨k y, hinv k y y.property⟩
      invFun := fun y ↦ ⟨k.symm y, hinv k.symm y y.property⟩
      left_inv := fun y ↦ by simp
      right_inv := fun y ↦ by simp
      map_rel_iff' := by simp }
  have horb (y : L) (h : y ∈ orbit x) : ∃ h' : y ∈ K, (⟨y, h'⟩ : K) ∈ orbit (⟨x, hx⟩ : K) := by
    obtain ⟨k, rfl⟩ := h
    exact ⟨hinv k x hx, res k, rfl⟩
  have : Countable (K ≃o K) := by
    choose Ψ hΨ _ using fun ψ : K ≃o K ↦ exists_extension hK ψ
    refine Function.Injective.countable (f := Ψ) fun ψ ψ' h ↦ ?_
    ext k
    rw [← hΨ, ← hΨ, h]
  have fin := finite_of_cofinal (x := (⟨x, hx⟩ : K))
    (fun y ↦ by
      obtain ⟨a, ha, hay⟩ := y.property.1
      obtain ⟨h', ho⟩ := horb a ha
      exact ⟨_, ho, hay⟩)
    (fun y ↦ by
      obtain ⟨a, ha, hay⟩ := y.property.2
      obtain ⟨h', ho⟩ := horb a ha
      exact ⟨_, ho, hay⟩) (y := res g ⟨x, hx⟩) ⟨res g, rfl⟩
  refine (fin.image Subtype.val).subset ?_
  rintro z ⟨hz, hz'⟩
  obtain ⟨h', ho⟩ := horb z hz
  refine ⟨⟨z, h'⟩, ⟨ho, ?_⟩, rfl⟩
  rcases mem_uIcc.1 hz' with h | h
  · exact mem_uIcc.2 (.inl h)
  · exact mem_uIcc.2 (.inr h)

end TopologyByExample.CountableChain
