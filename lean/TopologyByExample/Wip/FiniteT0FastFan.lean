/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastDirectWedge
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A single family of interchangeable maxima

Start from an order and attach one, two or three new points
above a point whose principal ideal has maximum cardinality. Each new point
has more predecessors than any original point. Thus every automorphism
restricts to the original order and fixes the chosen point. When that point
has trivial stabilizer, the original points are fixed. The new tips
can be permuted arbitrarily, giving an abelian group for two tips and a
nonabelian group for three. One tip destroys semiregularity. With at least two tips,
semiregularity is equivalent to that of the original order. For three tips
the original order need not be rigid. Their common immediate predecessor
is fixed, and their permutations already fail to commute.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set
namespace TopologyByExample.FinitePoset
open PerfectWedge FastCap FiniteT0

/-- A family of incomparable successors attached to a single point. -/
inductive Fan {X : Type} (x : X) (k : ℕ) where
  /-- An original point. -/
  | old : X → Fan x k
  /-- One of the new maxima. -/
  | tip : Fin k → Fan x k

namespace Fan
variable {X : Type} {x : X} {k : ℕ}

/-- Enumerate the new tips after the original points. -/
def asSum : Fan x k ≃ X ⊕ Fin k where
  toFun
    | old a => .inl a
    | tip i => .inr i
  invFun
    | .inl a => old a
    | .inr i => tip i
  left_inv a := by cases a <;> rfl
  right_inv a := by cases a <;> rfl

instance [Finite X] : Finite (Fan x k) := Finite.of_equiv _ asSum.symm

variable [PartialOrder X]

/-- Extend the order only below each new maximal point. -/
def rel : Fan x k → Fan x k → Prop
  | old a, old b => a ≤ b
  | old a, tip _ => a ≤ x
  | tip _, old _ => False
  | tip i, tip j => i = j

instance : PartialOrder (Fan x k) where
  le := rel
  le_refl a := by cases a <;> first | exact le_refl (α := X) _ | rfl
  le_trans a b c h g := by
    cases a <;> cases b <;> cases c
    · exact le_trans (α := X) h g
    · exact le_trans (α := X) h g
    · exact g.elim
    · exact h
    · exact h.elim
    · exact h.elim
    · exact g.elim
    · exact Eq.trans h g
  le_antisymm a b h g := by
    cases a <;> cases b
    · exact congrArg old (le_antisymm (α := X) h g)
    · exact g.elim
    · exact h.elim
    · exact congrArg tip h

instance [DecidableLE X] : DecidableLE (Fan x k)
  | old a, old b => inferInstanceAs (Decidable (a ≤ b))
  | old a, tip _ => inferInstanceAs (Decidable (a ≤ x))
  | tip _, old _ => isFalse id
  | tip i, tip j => inferInstanceAs (Decidable (i = j))

instance : TopologicalSpace (Fan x k) := Topology.upperSet _
instance : Topology.IsUpperSet (Fan x k) := ⟨rfl⟩

/-- Send each tip to its unique immediate predecessor. -/
def collapse : ComparableRetraction (Fan x k) X where
  r
    | old a => a
    | tip _ => x
  i := old
  mr := by
    rintro (a | i) (b | j) h
    · exact h
    · exact h
    · exact (show False from h).elim
    · exact le_rfl
  mi := fun _ _ h ↦ h
  fix _ := rfl
  comparable := .inl (by rintro (a | i) <;> exact le_rfl)

private theorem tipMax (i : Fin k) : IsMax (tip i : Fan x k) := by
  rintro (b | j) h
  · exact (show False from h).elim
  · exact Eq.symm h


private theorem keep [Finite X] (d : Largest x) (f : Equiv.Perm (Fan x k)) (hf : PreservesOrder f)
    (a : X) : old (collapse.r (f (old a))) = f (old a) := by
  cases eq : f (old a) with
  | old b => rfl
  | tip i =>
    have le : (Iic (tip i : Fan x k)).ncard ≤ (Iic a).ncard := by
      refine ncard_le_ncard_of_injOn (fun z ↦ collapse.r (f.symm z)) ?_ ?_
      · intro z h
        have l : f.symm z ≤ old a := (hf _ _).mp (by rw [f.apply_symm_apply, eq]; exact h)
        exact collapse.mr l
      · have undo (z : Fan x k) (h : z ∈ Iic (tip i)) :
            old (collapse.r (f.symm z)) = f.symm z := by
          have l : f.symm z ≤ old a := (hf _ _).mp (by rw [f.apply_symm_apply, eq]; exact h)
          cases he : f.symm z with
          | old b => rfl
          | tip j => rw [he] at l; exact (show False from l).elim
        exact fun u hu v hv e ↦ f.symm.injective
          ((undo u hu).symm.trans ((congrArg old e).trans (undo v hv)))
    have lt : (Iic x).ncard < (Iic (tip i : Fan x k)).ncard := by
      rw [← ncard_image_of_injective (Iic x)
        (show Function.Injective (old : X → Fan x k) from fun _ _ h ↦ old.inj h)]
      refine ncard_lt_ncard ⟨image_subset_iff.mpr (fun _ h ↦ h), fun h ↦ ?_⟩
      obtain ⟨b, _, e⟩ := h (mem_Iic.mpr le_rfl)
      cases e
    exact (lt.not_ge (le.trans (d a))).elim

private theorem anchorLe [Finite X] (d : Largest x) (hk : 0 < k)
    (f : Equiv.Perm (Fan x k)) (hf : PreservesOrder f) : f (old x) ≤ old x := by
  let i : Fin k := ⟨0, hk⟩
  have le : f (old x) ≤ f (tip i) := (hf _ _).mpr (show x ≤ x from le_rfl)
  have below : f (old x) ≤ old x := by
    cases eq : f (tip i) with
    | old a =>
      have e := keep d _ hf.symm a
      rw [← eq, f.symm_apply_apply] at e
      cases e
    | tip j =>
      rw [eq, ← keep d f hf x] at le
      rw [← keep d f hf x]
      exact le
  exact below

/-- Fixing the anchor forces every point of the original space to be fixed. -/
def Pinned {X : Type} [PartialOrder X] (x : X) : Prop :=
  ∀ e : Equiv.Perm X, PreservesOrder e → e x = x → ∀ a, e a = a

private theorem fixOld [Finite X] (d : Largest x) (hr : Pinned x) (hk : 0 < k)
    (f : Equiv.Perm (Fan x k))
    (hf : PreservesOrder f) (a : X) : f (old a) = old a :=
  PerfectWedge.fixImageOf (i := old) (p := collapse.r) (fun _ ↦ rfl)
    collapse.mi collapse.mr
    f hf (fun e he h ↦ hr e he (old.inj ((h x).trans (by
      refine le_antisymm (anchorLe d hk f hf) ?_
      have le := (hf _ _).mpr (anchorLe d hk _ hf.symm)
      rwa [f.apply_symm_apply] at le)))) (keep d f hf) (keep d _ hf.symm) a

private def liftPerm (e : Equiv.Perm (Fin k)) : Equiv.Perm (Fan x k) :=
  (asSum.trans (Equiv.sumCongr (Equiv.refl _) e)).trans asSum.symm

private theorem lift_ok (e : Equiv.Perm (Fin k)) :
    PreservesOrder (liftPerm e : Equiv.Perm (Fan x k)) := by
  rintro (a | i) (b | j)
  · rfl
  · rfl
  · rfl
  · exact e.injective.eq_iff

private theorem notRigid (h : 2 ≤ k) : ¬ OrderRigid (Fan x k) := by
  let i : Fin k := ⟨0, by omega⟩
  let j : Fin k := ⟨1, by omega⟩
  intro hr
  have e : Equiv.swap i j i = i := tip.inj (hr _ (lift_ok (Equiv.swap i j)) (tip i))
  rw [Equiv.swap_apply_left] at e
  exact Nat.one_ne_zero (congrArg Fin.val e)

private theorem tipAction [Finite X] (d : Largest x) (hr : Pinned x)
    (f : Equiv.Perm (Fan x 2))
    (hf : PreservesOrder f) : ∃ e : Equiv.Perm (Fin 2), ∀ i, f (tip i) = tip (e i) := by
  have ht (i : Fin 2) : ∃ j, f (tip i) = tip j := by
    cases eq : f (tip i) with
    | old a => exact nomatch f.injective (eq.trans (fixOld d hr (by decide) f hf a).symm)
    | tip j => exact ⟨j, rfl⟩
  choose g hg using ht
  have inj : Function.Injective g := fun a b e ↦ tip.inj (f.injective
    ((hg a).trans ((congrArg tip e).trans (hg b).symm)))
  exact ⟨Equiv.ofBijective g (Finite.injective_iff_bijective.mp inj), hg⟩

private theorem commute [Finite X] (d : Largest x) (hr : Pinned x) :
    OrderAutomorphismsCommute (Fan x 2) := by
  rintro f g hf hg (a | i)
  · rw [fixOld d hr (by decide) f hf, fixOld d hr (by decide) g hg, fixOld d hr (by decide) f hf]
  obtain ⟨e, he⟩ := tipAction d hr f hf
  obtain ⟨l, hl⟩ := tipAction d hr g hg
  rw [he, hl, he, hl]
  have eq : ∀ u v : Equiv.Perm (Fin 2), ∀ j, u (v j) = v (u j) := by decide
  exact congrArg tip (eq _ _ _)

private theorem noncommute : ¬ OrderAutomorphismsCommute (Fan x 3) := by
  intro h
  have e := h _ _ (lift_ok (Equiv.swap 0 1)) (lift_ok (Equiv.swap 1 2)) (tip 0)
  have bad : Equiv.swap (0 : Fin 3) 1 (Equiv.swap 1 2 0) =
      Equiv.swap 1 2 (Equiv.swap 0 1 0) := tip.inj e
  exact absurd bad (by decide)

private theorem semi [TopologicalSpace X] [Topology.IsUpperSet X]
    (hs : SemiregularSpace X) (h : 2 ≤ k) : SemiregularSpace (Fan x k) := by
  apply semiregularSpace_iff_common_upper_bounds.mpr
  intro a b near
  cases b with
  | tip i =>
    obtain ⟨z, az, bz⟩ := near _ le_rfl
    exact az.trans (tipMax i bz)
  | old b =>
    cases a with
    | old a =>
      apply (show a ≤ b → (old a : Fan x k) ≤ old b from id)
      apply semiregularSpace_iff_common_upper_bounds.mp hs
      intro c bc
      obtain ⟨z, az, cz⟩ := near (old c) bc
      exact ⟨collapse.r z, collapse.mr az, collapse.mr cz⟩
    | tip i =>
      obtain ⟨z, iz, bz⟩ := near _ le_rfl
      have bx : b ≤ x := bz.trans (tipMax i iz)
      have eq (j : Fin k) : i = j := by
        obtain ⟨w, iw, jw⟩ := near (tip j) bx
        exact iw.trans (tipMax j jw)
      exact (Nat.zero_ne_one (congrArg Fin.val
        ((eq ⟨0, by omega⟩).symm.trans (eq ⟨1, by omega⟩)))).elim

private theorem minimal {a : X} (ha : IsMin a) : IsMin (old a : Fan x k) := by
  rintro (b | i) h
  · exact ha h
  · exact (show False from h).elim

private theorem reflect [TopologicalSpace X] [Topology.IsUpperSet X]
    (mx : IsMax x) (hs : SemiregularSpace (Fan x k)) : SemiregularSpace X := by
  apply semiregularSpace_iff_common_upper_bounds.mpr
  intro a b near
  change (old a : Fan x k) ≤ old b
  apply semiregularSpace_iff_common_upper_bounds.mp hs
  rintro (c | i) bc
  · obtain ⟨z, az, cz⟩ := near c bc
    exact ⟨old z, az, cz⟩
  · obtain ⟨z, az, xz⟩ := near x bc
    exact ⟨tip i, az.trans (mx xz), le_rfl⟩

private theorem single (mx : IsMax x) : ¬ SemiregularSpace (Fan x 1) := by
  intro hs
  apply (show ¬ (tip 0 : Fan x 1) ≤ old x from fun h ↦ h)
  apply semiregularSpace_iff_common_upper_bounds.mp hs
  rintro (a | i) ha
  · exact ⟨tip 0, le_rfl, mx ha⟩
  · exact ⟨tip 0, le_rfl, Subsingleton.elim i (0 : Fin 1)⟩

private theorem oneRigid [Finite X] (d : Largest x) (hr : Pinned x) :
    OrderRigid (Fan x 1) := by
  rintro f hf (a | i)
  · exact fixOld d hr (by decide) f hf a
  · cases eq : f (tip i) with
    | old a => exact absurd (f.injective (eq.trans (fixOld d hr (by decide) f hf a).symm)) (by simp)
    | tip j => exact congrArg tip (Subsingleton.elim j i)

private theorem reflectED [Finite X] [TopologicalSpace X] [Topology.IsUpperSet X] (hk : 0 < k)
    (e : ExtremallyDisconnected (Fan x k)) : ExtremallyDisconnected X := by
  classical
  apply extremallyDisconnected_iff_unique_maximum_above.mpr
  intro z a b ma mb za zb
  have lift (y : X) (my : IsMax y) (zy : z ≤ y) :
      ∃ t : Fan x k, IsMax t ∧ old z ≤ t ∧ collapse.r t = y := by
    by_cases h : y = x
    · subst y
      exact ⟨tip ⟨0, hk⟩, tipMax _, zy, rfl⟩
    refine ⟨old y, ?_, zy, rfl⟩
    rintro (c | i) hy
    · exact my hy
    · exact (h (my.eq_of_le hy)).elim
  obtain ⟨u, mu, zu, rfl⟩ := lift a ma za
  obtain ⟨v, mv, zv, rfl⟩ := lift b mb zb
  exact congrArg collapse.r (extremallyDisconnected_iff_unique_maximum_above.mp e (old z)
    _ _ mu mv zu zv)

theorem agrees [Finite X] [TopologicalSpace X] [Topology.IsUpperSet X] {r : Slices.Row 32}
    (h : ∀ i, (coordinate i).holds X ↔ r i = true)
    (hr : k ≠ 3 → Pinned x) (hn : r 8 = false) (he : r 11 = false) (hd : r 12 = false)
    (mx : IsMax x) (d : Largest x) (hk : k = 1 ∨ k = 2 ∨ k = 3) :
    ∀ i, (coordinate i).holds (Fan x k) ↔
      decoratedRow r (k == 1) (k != 3) (if k = 1 then false else r 10) true i = true := by
  refine collapse.row h ?_ ?_ ?_ ?_ ?_ ?_ (iff_of_true ?_ rfl)
  · intro n
    apply Bool.false_ne_true (hn.symm.trans ((h 8).mp ?_))
    apply normalSpace_iff_unique_minimum_below.mpr
    intro z a b ma mb az bz
    exact old.inj (normalSpace_iff_unique_minimum_below.mp n (old z) _ _
      (minimal ma) (minimal mb) az bz)
  · intro e
    exact Bool.false_ne_true (he.symm.trans ((h 11).mp (reflectED (by omega) e)))
  · refine iff_of_false (fun dim ↦ Bool.false_ne_true (hd.symm.trans ((h 12).mp ?_))) (by simp [hd])
    apply FinitePoset.dimAtMostOneSpace_iff.mpr
    intro z
    refine le_trans ?_ (FinitePoset.dimAtMostOneSpace_iff.mp dim (old z))
    exact ncard_le_ncard_of_injOn old (fun a ha ↦ ⟨minimal ha.1, ha.2⟩) (fun _ _ _ _ e ↦ old.inj e)
  · rcases hk with rfl | rfl | rfl
    · exact iff_of_true (oneRigid d (hr (by decide))) rfl
    · exact iff_of_false (notRigid (by decide)) Bool.false_ne_true
    · exact iff_of_false (notRigid (by decide)) Bool.false_ne_true
  · rcases hk with rfl | rfl | rfl
    · refine iff_of_true ?_ rfl
      intro e f he hf a
      rw [oneRigid d (hr (by decide)) e he, oneRigid d (hr (by decide)) e he]
    · exact iff_of_true (commute d (hr (by decide))) rfl
    · exact iff_of_false noncommute Bool.false_ne_true
  · split
    · subst k
      exact iff_of_false (single mx) Bool.false_ne_true
    · exact (Iff.intro (reflect mx) (fun hs ↦ semi hs (by omega))).trans (h 10)
  · intro f hf
    have pos : 0 < k := by omega
    refine ⟨old x, le_antisymm (anchorLe d pos f hf) ?_⟩
    have le := (hf _ _).mpr (anchorLe d pos _ hf.symm)
    rwa [f.apply_symm_apply] at le


/-- Append one or more maximal points to the enumeration. -/
def model (p : Model) (a : p.carrier) (k : ℕ) : Model where
  carrier := Fan a k
  width := p.width + k
  label := asSum.toEmbedding.trans
    ((p.label.sumMap (Function.Embedding.refl _)).trans finSumFinEquiv.toEmbedding)
  points := p.points.map old ++ (List.finRange k).map tip
  nodup := by
    refine List.nodup_append.mpr ⟨p.nodup.map (fun _ _ e ↦ old.inj e),
      (List.nodup_finRange _).map (fun _ _ e ↦ tip.inj e), ?_⟩
    simp
  complete z := by cases z <;> simp [p.complete]

/-- The symmetry profile after adding tips. -/
def word (w k : ℕ) : ℕ :=
  (if k == 1 then 1048768 else if k == 2 then 1048704 else 1048576) |||
    ((if k == 1 then 4294455296 else 4294456320) &&& w)

theorem word_eq (w k : ℕ) (hk : k = 1 ∨ k = 2 ∨ k = 3) :
    decoratedRow (wordRow32 w) (k == 1) (k != 3) (if k = 1 then false else wordRow32 w 10)
      true = wordRow32 (word w k) := by
  funext i
  rcases hk with rfl | rfl | rfl <;> unfold word wordRow32 <;>
    simp only [Nat.testBit_or, Nat.testBit_and] <;>
    fin_cases i <;> rfl

/-- Use a largest ideal to distinguish all new tips from all original points. -/
def certified {w v : ℕ} (k : ℕ) (b : Certified w)
    (h : (k ≠ 3 → w.testBit 6 = true) ∧ w.testBit 8 = false ∧ w.testBit 11 = false ∧
      w.testBit 12 = false ∧ (k = 1 ∨ k = 2 ∨ k = 3) ∧ word w k = v) : Certified v :=
  let p := FixedWedge.choosePoint b h.2.1
  ⟨model b.model p.point k, by
    unfold Model.Realises
    rw [← h.2.2.2.2.2, ← word_eq _ _ h.2.2.2.2.1]
    exact agrees b.correct (fun hk e he _ ↦ rigidSpace_iff.mp ((b.correct 6).mpr (h.1 hk)) e he)
      h.2.1 h.2.2.1 h.2.2.2.1 p.spec.1 p.spec.2.1 h.2.2.2.2.1⟩

assert_standard_axioms certified

end Fan
end TopologyByExample.FinitePoset
