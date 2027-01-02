/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyFrame
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# The action of a memory on an iteration of codes

The automorphisms of a memory rename the atoms of hereditarily countable codes. A condition of a
finite support iteration on these codes is again such a code, and renaming its atoms moves its
values. Hence, if the relation named at each stage is invariant, the automorphisms act on every
stage of the iteration, and its conditions have the supports needed for the localization of
colours.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms

section Codes

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A x y β : ZFSet.{u}}
  {g : ZFSet.{u} → ZFSet.{u}}

theorem pair_mem_codes (hA : A ∈ V) (hx : x ∈ Syntax.W V A) (hy : y ∈ Syntax.W V A) :
    ZFSet.pair x y ∈ Syntax.W V A := by
  have hxV := trans (Syntax.W_mem hA) hx
  have hyV := trans (Syntax.W_mem hA) hy
  have h₁ : ({x} : ZFSet.{u}) ∈ Syntax.W V A := Syntax.of_countable hA (singleton_mem hxV)
    (isCountableIn_singleton hxV) fun z hz ↦ ZFSet.mem_singleton.1 hz ▸ hx
  have hxy : ({x, y} : ZFSet.{u}) ∈ V := insert_mem hxV (singleton_mem hyV)
  have h₂ : ({x, y} : ZFSet.{u}) ∈ Syntax.W V A := Syntax.of_countable hA hxy
    (isCountableIn_insert hxV (singleton_mem hyV) (isCountableIn_singleton hyV)) fun z hz ↦ by
      rcases ZFSet.mem_pair.1 hz with rfl | rfl
      exacts [hx, hy]
  have h₁V := trans (Syntax.W_mem hA) h₁
  have h₂V := trans (Syntax.W_mem hA) h₂
  exact Syntax.of_countable hA (pair_mem hxV hyV) (isCountableIn_insert h₁V (singleton_mem h₂V)
    (isCountableIn_singleton h₂V)) fun z hz ↦ by
      rcases ZFSet.mem_pair.1 hz with rfl | rfl
      exacts [h₁, h₂]

omit [TransitiveModel V] in
theorem notMem_atoms (hl : Syntax.Large V A) (hc : IsCountableIn V x) : x ∉ A :=
  fun h ↦ hl x h hc

/-- Renaming atoms fixes the countable ordinals. -/
theorem move_ordinal (hl : Syntax.Large V A) (hβ : β ∈ aleph1In V) :
    Syntax.move A g β = β := by
  induction β using ZFSet.inductionOn with | _ β ih
  have hn := notMem_atoms hl (isCountableIn_of_mem_aleph1In hβ)
  have he : ∀ z ∈ β, Syntax.move A g z = z := fun z hz ↦
    ih z hz (isOrdinal_aleph1In.isTransitive _ hβ hz)
  ext z
  rw [Syntax.mem_move hn]
  exact ⟨fun ⟨w, hw, h⟩ ↦ by rw [h, he w hw]; exact hw, fun hz ↦ ⟨z, hz, (he z hz).symm⟩⟩

theorem move_pair (hl : Syntax.Large V A) (hx : x ∈ V) (hy : y ∈ V) :
    Syntax.move A g (ZFSet.pair x y) = ZFSet.pair (Syntax.move A g x) (Syntax.move A g y) := by
  have h₂ : ({x, y} : ZFSet.{u}) ∈ V := insert_mem hx (singleton_mem hy)
  have hp : ∀ a b : ZFSet.{u}, a ∈ V → b ∈ V →
      Syntax.move A g {a, b} = {Syntax.move A g a, Syntax.move A g b} := by
    intro a b ha hb
    have hn := notMem_atoms hl (isCountableIn_insert ha (singleton_mem hb)
      (isCountableIn_singleton hb))
    ext z
    rw [Syntax.mem_move hn, ZFSet.mem_pair]
    constructor
    · rintro ⟨w, hw, rfl⟩
      rcases ZFSet.mem_pair.1 hw with rfl | rfl
      exacts [.inl rfl, .inr rfl]
    · rintro (rfl | rfl)
      exacts [⟨a, ZFSet.mem_pair.2 (.inl rfl), rfl⟩, ⟨b, ZFSet.mem_pair.2 (.inr rfl), rfl⟩]
  have hs (a : ZFSet.{u}) : ({a} : ZFSet.{u}) = {a, a} := by
    ext z
    rw [ZFSet.mem_singleton, ZFSet.mem_pair, or_self]
  unfold ZFSet.pair
  rw [hp _ _ (singleton_mem hx) h₂, hp x y hx hy, hs x, hp x x hx hx, ← hs]

end Codes

section

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V} {I : FSFrame V}

/-- The atoms of a memory. -/
abbrev atoms (D : Memory V) : ZFSet.{u} := alphabet (aleph1In V) D.I D.L

theorem atoms_mem (D : Memory V) : atoms D ∈ V := alphabet_mem aleph1In_mem D.memI D.memL

theorem atoms_large (D : Memory V) : Syntax.Large V (atoms D) := large D.memI D.memL

/-- The automorphisms of a memory as renamings of the atoms and as permutations of the codes. -/
structure AtomAction (D : Memory V) where
  /-- The action on atoms. -/
  atom : Memory.Aut D → ZFSet.{u} → ZFSet.{u}
  /-- Countable pieces of the action on atoms belong to the ground model. -/
  isLocal : ∀ e, Syntax.Local V (atoms D) (atom e)
  /-- Labels are renamed. -/
  label : ∀ e, ∀ a ∈ D.L, atom e (label (aleph1In V) a) = Atoms.label (aleph1In V) (e.b a)
  /-- The index of a digit is renamed. -/
  bit : ∀ e, ∀ i ∈ D.I, ∀ ν ∈ aleph1In V, ∀ n ∈ ZFSet.omega, ∀ b ∈ zfNat 2,
    atom e (digitAt (aleph1In V) i ν n b) = digitAt (aleph1In V) (e.i i) ν n b
  /-- The permutation of the codes. -/
  motion : Memory.Aut D → Motion V (Syntax.W V (atoms D))
  /-- Codes are moved by renaming their atoms. -/
  motion_eq : ∀ e, ∀ x ∈ Syntax.W V (atoms D),
    (motion e).fn x = Syntax.move (atoms D) (atom e) x
  /-- The set of codes is invariant. -/
  motion_mem : ∀ e x, (motion e).fn x ∈ Syntax.W V (atoms D) ↔ x ∈ Syntax.W V (atoms D)

/-- The conditions of an iteration of length ω₁ on the codes are codes. -/
theorem conds_subset_codes (hW : I.W = Syntax.W V (atoms D)) (hL : I.L = aleph1In V) :
    I.conds I.L ⊆ Syntax.W V (atoms D) := by
  have hA := atoms_mem D
  intro p hp
  obtain ⟨hpV, hs, hf, hd⟩ := (I.mem_conds I.L_mem).1 hp
  refine Syntax.of_countable hA hpV
    (isCountableIn_of_isFiniteIn hpV (isFiniteIn_of_isFunction_dom_finite hpV hf hd)) fun z hz ↦ ?_
  obtain ⟨β, hβ, w, hw, rfl⟩ := ZFSet.mem_prod.1 (hs hz)
  exact pair_mem_codes hA (Syntax.ordinal_mem hA (hL ▸ hβ)) (hW ▸ hw)

namespace AtomAction

variable (T : AtomAction D) {P : ForcingPoset V}

/-- The automorphisms act on the conditions of an iteration on the codes. -/
theorem actsOn (hW : I.W = Syntax.W V (atoms D)) (hL : I.L = aleph1In V) (e : Memory.Aut D) :
    (T.motion e).ActsOn I where
  sub := conds_subset_codes hW hL
  carrier w := by rw [hW]; exact T.motion_mem e w
  set p hp t := by
    have hA := atoms_mem D
    have hpW := conds_subset_codes hW hL hp
    obtain ⟨hpV, -, hf, hd⟩ := (I.mem_conds I.L_mem).1 hp
    have hn := notMem_atoms (atoms_large D)
      (isCountableIn_of_isFiniteIn hpV (isFiniteIn_of_isFunction_dom_finite hpV hf hd))
    rw [T.motion_eq e p hpW, Syntax.mem_move hn]
    exact exists_congr fun z ↦ and_congr_right fun hz ↦ by
      rw [T.motion_eq e z (Syntax.subset_of_not_atom hA hpW hn hz)]
  pair β hβ w hw := by
    have hA := atoms_mem D
    have hβ' : β ∈ aleph1In V := hL ▸ hβ
    have hw' : w ∈ Syntax.W V (atoms D) := hW ▸ hw
    rw [T.motion_eq e _ (pair_mem_codes hA (Syntax.ordinal_mem hA hβ') hw'),
      T.motion_eq e w hw', move_pair (atoms_large D) (trans aleph1In_mem hβ')
        (trans (Syntax.W_mem hA) hw'), move_ordinal (atoms_large D) hβ']

/-- A poset of codes preserved by the action. -/
def toRenaming (h : ∀ e, (T.motion e).Preserves P) (hP : P.P ⊆ Syntax.W V (atoms D)) :
    Renaming D P (aleph1In V) where
  atom := T.atom
  isLocal := T.isLocal
  label := T.label
  bit := T.bit
  act e := (h e).outer hP
  act_eq e p hp := T.motion_eq e p (hP hp)

/-- The supports and the action on a poset of codes preserved by the action. -/
def supported (h : ∀ e, (T.motion e).Preserves P) (hP : P.P ⊆ Syntax.W V (atoms D)) :
    Supported D P :=
  (T.toRenaming h hP).supported isOrdinal_aleph1In aleph1In_mem (atoms_mem D) (atoms_large D) hP

@[simp]
theorem supported_act (h : ∀ e, (T.motion e).Preserves P) (hP : P.P ⊆ Syntax.W V (atoms D))
    (e : Memory.Aut D) : ((T.supported h hP).act e).fn = (T.motion e).fn := rfl

theorem mem_supported_on (h : ∀ e, (T.motion e).Preserves P) (hP : P.P ⊆ Syntax.W V (atoms D))
    {E B p : ZFSet.{u}} : p ∈ (T.supported h hP).on E B ↔
      p ∈ P.P ∧ Syntax.support (atoms D) p ⊆ alphabet (aleph1In V) E B :=
  (T.toRenaming h hP).mem_supported_on isOrdinal_aleph1In aleph1In_mem (atoms_mem D)
    (atoms_large D) hP

end AtomAction

end

section Iteration

variable {M : CTM.{u}} {D : Memory M.carrier} {I : FSFrame M.carrier} {b : ZFSet.{u}}

theorem stage_subset_codes (hW : I.W = Syntax.W M.carrier (atoms D))
    (hL : I.L = aleph1In M.carrier) (hb : b ∈ M.carrier) (hf : ZFSet.IsFunc I.L I.names b)
    {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L) :
    (I.poset b hb hf α hα).P ⊆ Syntax.W M.carrier (atoms D) :=
  (I.conds_mono (I.stage_mem hα) I.L_mem (I.stage_subset hα)).trans (conds_subset_codes hW hL)

/-- The automorphisms of the memory preserve all stages of an iteration on the codes if the
relation named at each stage is invariant. To prove the invariance at a stage one may use the
supports, the action and the colours given by the iteration before this stage. -/
theorem AtomAction.preserves_stages (T : AtomAction D)
    (hW : I.W = Syntax.W M.carrier (atoms D)) (hL : I.L = aleph1In M.carrier)
    (hb : b ∈ M.carrier) (hf : ZFSet.IsFunc I.L I.names b)
    (hc : ∀ β, ∀ hβ : β ∈ I.L, HasCCC M.carrier (I.before hb hf hβ))
    (hinv : ∀ β, ∀ hβ : β ∈ I.L, ∀ S : Supported D (I.before hb hf hβ),
      (∀ e, (S.act e).fn = (T.motion e).fn) → ∀ e, ∀ G, IsGeneric (I.before hb hf hβ) G →
        ∀ ξ ∈ I.W, ∀ η ∈ I.W, (ZFSet.pair ((T.motion e).fn ξ) ((T.motion e).fn η) ∈
            I.eval (apply b β) (genericSet (I.before hb hf hβ) ((S.act e).fn '' G)) ↔
          ZFSet.pair ξ η ∈ I.eval (apply b β) (genericSet (I.before hb hf hβ) G)))
    (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L) (e : Memory.Aut D) :
    (T.motion e).Preserves (I.poset b hb hf α hα) :=
  Motion.preserves_stages (T.actsOn hW hL) hb hf hc (fun β hβ h ↦
    hinv β hβ (T.supported h (stage_subset_codes hW hL hb hf (ZFSet.mem_insert_of_mem _ hβ)))
      fun _ ↦ rfl) α hα e

end Iteration

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
