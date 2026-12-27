/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationMoves.Relators
public import TopologyByExample.Theorems.PresentationMoves.Sphere
public import TopologyByExample.Theorems.Tietze.Retract
import Mathlib.Tactic.Group

/-!
# Geometric generator elimination

A generator occurring once in a defining word may be eliminated,
substituting its value in the remaining words. This works for any
presentation and either sign. In a two-relator example the resulting
presentation complex splits off a round two-sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationMoves

/-! ## Eliminating a generator with one defining relation

Label the new generator by none. After imposing its defining relation,
every word can be rewritten using the old generators. The strong
deformation then carries all remaining disks along.
-/

section

open Function

open scoped ContinuousMap

namespace Extra

variable {X G J : Type*} [TopologicalSpace X] {x : X}

/-- Include the old words in the expanded alphabet. -/
abbrev weaken : FreeGroup G →* FreeGroup (Option G) := FreeGroup.map some

/-- The new generator as a word. -/
abbrev y (G : Type*) : FreeGroup (Option G) := FreeGroup.of none

/-- The relator identifying the new generator with the old word. -/
def defining (w : FreeGroup G) : FreeGroup (Option G) := y G * (weaken w)⁻¹

/-- Use one labelled relation in the first stage. -/
def single (w : FreeGroup G) : Unit → FreeGroup (Option G) := fun _ ↦ defining w

/-- Substitute the chosen word for every occurrence of the new generator. -/
def replace (w : FreeGroup G) : FreeGroup (Option G) →* FreeGroup G :=
  FreeGroup.lift fun i ↦ i.elim w FreeGroup.of

@[simp] theorem replace_y (w : FreeGroup G) : replace w (y G) = w := FreeGroup.lift_apply_of

@[simp] theorem replace_old (w v : FreeGroup G) : replace w (weaken v) = v := by
  have he : (replace w).comp weaken = MonoidHom.id _ := by
    apply FreeGroup.ext_hom
    intro i
    simp [weaken, replace]
  exact DFunLike.congr_fun he v

theorem imposed_y (w : FreeGroup G) :
    impose (single w) (y G) = impose (single w) (weaken w) := by
  have h : impose (single w) (y G * (weaken w)⁻¹) = 1 := impose_one (single w) ()
  rwa [map_mul, map_inv, mul_inv_eq_one] at h

theorem imposed_replace (w : FreeGroup G) (v : FreeGroup (Option G)) :
    impose (single w) v = impose (single w) (weaken (replace w v)) := by
  let f := impose (single w)
  have he : f = f.comp (weaken.comp (replace w)) := by
    apply FreeGroup.ext_hom
    rintro (_ | i)
    · rw [MonoidHom.comp_apply, MonoidHom.comp_apply]
      change f (y G) = f (weaken (replace w (y G)))
      rw [replace_y]
      exact imposed_y w
    change f (FreeGroup.of (some i)) = f (weaken (replace w (FreeGroup.of (some i))))
    rw [replace, FreeGroup.lift_apply_of]
    rfl
  exact DFunLike.congr_fun he v

variable (a : G → Path x x)

/-- Regard the old loops as loops in the enlarged base and add its new circle. -/
def letters : Option G → Path (old x x) (old x x)
  | none => fresh x
  | some i => (a i).map (old x).continuous

theorem old_realize (w : FreeGroup G) :
    (realize (letters a) (weaken w)).Homotopic ((realize a w).map (old x).continuous) := by
  rw [realize_map]
  exact (realize_rename (letters a) some w).symm

theorem old_attach (w : FreeGroup G) :
    (attachMap (letters a) (weaken w)).Homotopic ((old x).comp (attachMap a w)) := by
  rw [attachMap, attachMap, ← loop_map]
  exact loop_homotopic (old_realize _ _)

theorem defining_attach (w : FreeGroup G) :
    (attachMap (letters a) (defining w)).Homotopic (attaching (realize a w)) := by
  apply loop_homotopic
  have he := element_eq.mpr (old_realize a w)
  rw [← element_eq, defining, element_realize, map_mul, map_inv, y, read_of,
    element_trans, element_symm, ← he, element_realize]
  rfl

/-- Eliminate the new generator and its defining relation, substituting
the given old word in every other relation. -/
theorem eliminate (w : FreeGroup G) (r : J → FreeGroup (Option G)) :
    Nonempty (Attach (letters a) (Sum.elim (single w) r) ≃ₕ Attach a (replace w ∘ r)) := by
  let s : J → FreeGroup (Option G) := fun j ↦ weaken (replace w (r j))
  obtain ⟨e⟩ := change_block (letters a) (single w) (s := r) (t := s)
    fun j ↦ imposed_replace w (r j)
  let p := realize a w
  let q (j : J) := attachMap a (replace w (r j))
  let b := fun _ : Unit ↦ attaching p
  let d := fun j ↦ (old x).comp (q j)
  have hf (j : Unit ⊕ J) :
      (attachMap (letters a) (Sum.elim (single w) s j)).Homotopic (Sum.elim b d j) := by
    cases j with
    | inl => exact defining_attach a w
    | inr => exact old_attach _ _
  obtain ⟨c⟩ := ConeFamily.equivalent
    (p := attachMap (letters a) ∘ Sum.elim (single w) s) hf
  exact ⟨e.trans (c.trans ((ConeFamily.stages b d).toHomotopyEquiv.trans (cancel p q)))⟩

end Extra

end

/-! ## The elementary Tietze move for ordinary presentation complexes

Split the alphabet into one generator and all the others. After a
cyclic permutation and a possible inversion, a relation containing the
chosen generator just once is a defining relation.
-/

section

open Function

open scoped ContinuousMap

namespace Bouquet

open Extra

variable {G : Type*}

/-- Place the new letter in the second summand and the old letters in the first. -/
def letter : Option G → C(UnitAddCircle, Base (vertex G))
  | none => edge (vertex G)
  | some i => (old (vertex G)).comp (branch i)

@[simp] theorem letter_zero (i : Option G) : letter i 0 = old (vertex G) (vertex G) := by
  cases i with
  | none => exact (meet _).symm
  | some i => simp [letter]

/-- From the expanded bouquet to the one-circle enlargement. -/
def split (G : Type*) : C(Bouquet (Option G), Base (vertex G)) :=
  paste _ letter letter_zero

/-- Reassemble the bouquet. -/
def merge (G : Type*) : C(Base (vertex G), Bouquet (Option G)) :=
  ⟨WedgeAt.paste (map some) (branch none), WedgeAt.continuous_paste (map some).continuous
    (branch none).continuous (by rw [map_vertex, branch_zero])⟩

@[simp] theorem merge_old (z : Bouquet G) :
    merge G (old (vertex G) z) = map some z :=
  WedgeAt.paste_inl _ _ z

@[simp] theorem merge_edge (s : UnitAddCircle) :
    merge G (edge (vertex G) s) = branch none s :=
  WedgeAt.paste_inr _ _ (by rw [map_vertex, branch_zero]) s

@[simp] theorem split_vertex (G : Type*) :
    split G (vertex (Option G)) = old (vertex G) (vertex G) := rfl

@[simp] theorem split_some (i : G) (s : UnitAddCircle) :
    split G (branch (some i) s) = old (vertex G) (branch i s) := rfl

@[simp] theorem split_none (G : Type*) (s : UnitAddCircle) :
    split G (branch none s) = edge (vertex G) s := rfl

/-- Splitting off one generator gives a one-circle enlargement. -/
def splitEquiv (G : Type*) : Bouquet (Option G) ≃ₜ Base (vertex G) where
  toFun := split G
  invFun := merge G
  left_inv := by
    refine cases (by simp) ?_
    rintro (_ | i) s <;> simp
  right_inv := by
    intro z
    have h : z ∈ Set.range (old (vertex G)) ∪ Set.range (edge (vertex G)) :=
      WedgeAt.range_inl_union_range_inr.symm ▸ Set.mem_univ z
    rcases h with ⟨a, rfl⟩ | ⟨s, rfl⟩
    · induction a using cases with
      | h => simp
      | e => simp
    simp
  continuous_toFun := (split G).continuous
  continuous_invFun := (merge G).continuous

theorem split_letters (G : Type*) :
    (fun i ↦ (generator i).map (split G).continuous) = letters generator := by
  funext i
  cases i <;> rfl

theorem split_map (v : FreeGroup (Option G)) :
    (split G).comp (attachMap generator v) = attachMap (letters generator) v := by
  rw [attachMap_map, split_letters]
  rfl

/-- The splitting coordinate change on presentation complexes. -/
def splitComplex {J : Type*} (r : J → FreeGroup (Option G)) :
    Complex r ≃ₜ Attach (letters generator) r :=
  ConeFamily.congr (splitEquiv G) (Equiv.refl _) (fun _ ↦ Homeomorph.refl _)
    fun j s ↦ (DFunLike.congr_fun (split_map (r j)) s).symm

end Bouquet

open Extra

variable {G J : Type*}

/-- Geometric Tietze generator elimination in the defining orientation. -/
theorem tietze (w : FreeGroup G) (r : J → FreeGroup (Option G)) :
    Nonempty (Complex (Sum.elim (single w) r) ≃ₕ Complex (replace w ∘ r)) := by
  obtain ⟨e⟩ := eliminate Bouquet.generator w r
  exact ⟨(Bouquet.splitComplex _).toHomotopyEquiv.trans e⟩

/-- Eliminate a generator that occurs once in a designated word. Either sign is allowed. -/
theorem tietze_word (u v : FreeGroup G) (inverse : Bool) (r : J → FreeGroup (Option G)) :
    let letter := if inverse then (y G)⁻¹ else y G
    let first := fun _ : Unit ↦ weaken u * letter * weaken v
    let w := if inverse then v * u else (v * u)⁻¹
    Nonempty (Complex (Sum.elim first r) ≃ₕ Complex (replace w ∘ r)) := by
  intro letter first w
  obtain ⟨e⟩ := tietze w r
  refine ⟨(Classical.choice (reorient Bouquet.generator
    (Sum.elim first r) (s := Sum.elim (single w) r) ?_)).trans e⟩
  rintro (_ | j)
  · refine ⟨if inverse then (weaken v)⁻¹ else weaken u, inverse, ?_⟩
    cases inverse <;> simp [first, letter, single, defining, w] <;> group
  exact ⟨1, false, by simp⟩

/-- Simultaneously relabel both generators and relations. -/
theorem relabel_all {H K : Type*} {r : J → FreeGroup G} {s : K → FreeGroup H}
    (e : G ≃ H) (d : K ≃ J) (h : ∀ k, FreeGroup.map e (r (d k)) = s k) :
    Nonempty (Complex r ≃ₕ Complex s) := by
  have hs : (FreeGroup.map e ∘ r) ∘ d = s := funext h
  obtain ⟨a⟩ := rename r e
  rw [← hs]
  exact ⟨a.trans (relabel _ _).symm.toHomotopyEquiv⟩

/-- A relator written with one occurrence of the new generator. -/
def oneOccurrence (u v : FreeGroup G) (inverse : Bool) : FreeGroup (Option G) :=
  weaken u * (if inverse then (y G)⁻¹ else y G) * weaken v

/-- Solve a relation in which the new generator occurs just once. -/
def solve (u v : FreeGroup G) (inverse : Bool) : FreeGroup G :=
  if inverse then v * u else (v * u)⁻¹

/-- The generator and relation can be chosen by arbitrary labels. -/
theorem tietze_at {H : Type*} (r : J → FreeGroup G) (e : G ≃ Option H) (j : J)
    {u v : FreeGroup H} {inverse : Bool}
    (h : FreeGroup.map e (r j) = oneOccurrence u v inverse) :
    Nonempty (Complex r ≃ₕ Complex (fun i : {i // i ≠ j} ↦
      replace (solve u v inverse) (FreeGroup.map e (r i.val)))) := by
  classical
  let d : Unit ⊕ {i // i ≠ j} ≃ J :=
    (Equiv.sumComm _ _).trans (Equiv.subtypeNeSumPUnit j)
  let s (i : {i // i ≠ j}) := FreeGroup.map e (r i.val)
  obtain ⟨a⟩ := relabel_all (r := r)
    (s := Sum.elim (fun _ : Unit ↦ oneOccurrence u v inverse) s)
    e d (by
      rintro (_ | i)
      · exact h
      rfl)
  obtain ⟨b⟩ := tietze_word u v inverse s
  exact ⟨a.trans b⟩

/-- An empty family of relators gives the bouquet of the generators. -/
def noRelations [IsEmpty J] (r : J → FreeGroup G) : Complex r ≃ₜ Bouquet G :=
  ConeFamily.empty (attachMap Bouquet.generator ∘ r)

end

/-! ## A two-relator presentation reducing to a sphere summand

After the commutator is imposed, the second word is a conjugate of
the inverse of one letter. Use that letter as the new generator to
eliminate. The first word then vanishes.
-/

section

open Function

open scoped ContinuousMap

namespace Pair

open Extra

/-- The two old letters and an extra generator. -/
abbrev Alphabet := Option Bool

/-- Letter a. -/
abbrev a : FreeGroup Alphabet := FreeGroup.of (some false)

/-- Letter b. -/
abbrev b : FreeGroup Alphabet := y Bool

/-- Letter c. -/
abbrev c : FreeGroup Alphabet := FreeGroup.of (some true)

/-- The commutator abAB. -/
def first : Unit → FreeGroup Alphabet := fun _ ↦ a * b * a⁻¹ * b⁻¹

/-- The other word AbaBcBC. -/
def second : Unit → FreeGroup Alphabet :=
  fun _ ↦ a⁻¹ * b * a * b⁻¹ * c * b⁻¹ * c⁻¹

/-- The shorter word cBC. -/
def short : Unit → FreeGroup Alphabet := fun _ ↦ c * b⁻¹ * c⁻¹

/-- The ordinary complex of the original pair. -/
abbrev Original := Complex (Sum.elim first second)

/-- The bouquet of two circles with a sphere summand. -/
abbrev Result := WedgeAt (Bouquet Bool) (EuclSphere 2) (Bouquet.vertex Bool) south

theorem commute : Commute (impose first a) (impose first b) := by
  have h := impose_one first ()
  simp only [first, map_mul, map_inv] at h
  rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at h
  exact h

theorem shorter (j : Unit) : impose first (second j) = impose first (short j) := by
  simp only [second, short, map_mul, map_inv]
  rw [commute.inv_left.eq, mul_assoc _ _ (impose first a), inv_mul_cancel, mul_one,
    mul_inv_cancel, one_mul]

/-- Shortening gives a homotopy equivalence of ordinary complexes. -/
theorem shorten : Nonempty (Original ≃ₕ Complex (Sum.elim first short)) :=
  change_block Bouquet.generator first shorter

theorem to_defining :
    Nonempty (Complex (Sum.elim short first) ≃ₕ
      Complex (Sum.elim (single (1 : FreeGroup Bool)) first)) := by
  apply reorient Bouquet.generator
  rintro (_ | _)
  · exact ⟨c, true, by simp [short, single, defining, b]⟩
  exact ⟨1, false, by simp⟩

theorem first_vanishes : replace (1 : FreeGroup Bool) ∘ first =
    fun _ ↦ (1 : FreeGroup Bool) := by
  funext j
  simp [first, b]

/-- The elimination leaves two generators and a single freely trivial word. -/
theorem eliminate :
    Nonempty (Original ≃ₕ Complex (fun _ : Unit ↦ (1 : FreeGroup Bool))) := by
  have e : Complex (Sum.elim first short) ≃ₜ Complex (Sum.elim short first) :=
    ConeFamily.congr (Homeomorph.refl _) (Equiv.sumComm _ _)
      (fun _ ↦ Homeomorph.refl _) (by rintro (_ | _) s <;> rfl)
  obtain ⟨p⟩ := shorten
  obtain ⟨q⟩ := to_defining
  obtain ⟨d⟩ := tietze (1 : FreeGroup Bool) first
  rw [first_vanishes] at d
  exact ⟨((p.trans e.toHomotopyEquiv).trans q).trans d⟩

/-- The exact wedge decomposition up to homotopy. -/
theorem decompose : Nonempty (Original ≃ₕ Result) := by
  obtain ⟨e⟩ := eliminate
  have h := loop_homotopic (realize_one (Bouquet.generator (G := Bool)))
  rw [loop_refl] at h
  obtain ⟨d⟩ := null_sphere h
  exact ⟨e.trans d⟩

theorem not_aspherical : ¬ AsphericalSpace Original := by
  obtain ⟨e⟩ := decompose
  exact fun h ↦ wedge_not_aspherical _
    ((CWComplexes.asphericalSpace_iff_of_homotopyEquiv e).mp h)

end Pair

end

end TopologyByExample.PresentationMoves
