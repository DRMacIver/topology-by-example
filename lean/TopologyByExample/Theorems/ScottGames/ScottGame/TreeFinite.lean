/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.TreePatch

/-!
# Finite demands and countably many descriptions of exclusions

Closing a finite set under the dependency rule gives a finite
set of entries at each node. Every omitted entry can therefore
be excluded by prescribing a node and finitely many binary digits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Tower

open SequentialScott.Tokens
open Cardinal hiding univ

/-- A set of tokens respecting all implications. -/
def ClosedUnder (E : Set OmegaOne) : Prop :=
  ∀ z ∈ E, ∀ j, rule z j ∈ E

variable {D E : Set OmegaOne}

private def grow (A : Set OmegaOne) : List ℕ → Set OmegaOne
  | [] => entries A root
  | j :: p => entries A (path.symm (j :: p)) ∪ (fun a ↦ next a j) '' grow A p

private theorem finite_grow (hf : D.Finite) (p : List ℕ) : (grow D p).Finite := by
  have h (c : Cell) : (entries D c).Finite :=
    hf.preimage (f := fun a ↦ code (c, a))
      (show Function.Injective (fun a ↦ code (c, a)) from fun _ _ he ↦
        congrArg Prod.snd (code.injective he)).injOn
  induction p with
  | nil => exact h _
  | cons j p ih => exact (h _).union (ih.image _)

private theorem grow_sub (hd : D ⊆ E) (he : ClosedUnder E) (p : List ℕ) :
    grow D p ⊆ entries E (path.symm p) := by
  induction p with
  | nil => exact fun _ h ↦ hd h
  | cons j p ih =>
    rintro a (h | h)
    · exact hd h
    obtain ⟨b, hb, rfl⟩ := h
    have hx := he _ (ih hb) j
    rw [rule_code, child, path.apply_symm_apply] at hx
    exact hx

theorem finite_closure (hf : D.Finite) (hd : D ⊆ E) (he : ClosedUnder E) :
    ∃ G, D ⊆ G ∧ G ⊆ E ∧ ClosedUnder G ∧ ∀ c, (entries G c).Finite := by
  let G := {z | (code.symm z).2 ∈ grow D (path (code.symm z).1)}
  have eq (c) : entries G c = grow D (path c) := by ext; simp [G, entries]
  refine ⟨G, ?_, ?_, ?_, fun c ↦ eq c ▸ finite_grow hf _⟩
  · intro z hz
    obtain ⟨⟨c, a⟩, rfl⟩ := code.surjective z
    change a ∈ entries G c
    rw [eq]
    have hm : a ∈ entries D (path.symm (path c)) := by rw [path.symm_apply_apply]; exact hz
    generalize path c = p at hm ⊢
    cases p with
    | nil => simpa [grow, root] using hm
    | cons j p => exact Or.inl hm
  · intro z hz
    obtain ⟨⟨c, a⟩, rfl⟩ := code.surjective z
    change a ∈ entries G c at hz
    rw [eq] at hz
    have h := grow_sub hd he _ hz
    rw [path.symm_apply_apply] at h
    exact h
  intro z hz j
  obtain ⟨⟨c, a⟩, rfl⟩ := code.surjective z
  change a ∈ entries G c at hz
  rw [eq] at hz
  rw [rule_code]
  change next a j ∈ entries G (child c j)
  rw [eq, child, path.apply_symm_apply]
  exact Or.inr (mem_image_of_mem _ hz)

/-- A countable list of possible conditions at one node. -/
abbrev Test := Cell × Finset (ℕ × Bool)

/-- A token whose address and digits match a finite test. -/
def matchesTest (q : Test) (z : OmegaOne) : Prop :=
  (code.symm z).1 = q.1 ∧ ∀ p ∈ q.2, word (code.symm z).2 p.1 = p.2

/-- All tokens meeting any listed condition are excluded. -/
def forbidden (F : Finset Test) := {z | ∃ q ∈ F, matchesTest q z}

private theorem separate_one (he : ∀ c, (entries E c).Finite) {z} (hz : z ∉ E) :
    ∃ q, matchesTest q z ∧ ∀ a ∈ E, ¬matchesTest q a := by
  classical
  obtain ⟨⟨c, a⟩, rfl⟩ := code.surjective z
  have hd (b : entries E c) : ∃ j, word b.val j ≠ word a j := by
    by_contra! h
    have e : b.val = a := word.injective (funext h)
    exact hz (e ▸ b.property)
  choose r hr using hd
  have := (he c).fintype
  let F := Finset.univ.image (fun b : entries E c ↦ (r b, word a (r b)))
  refine ⟨(c, F), ⟨by simp, ?_⟩, ?_⟩
  · intro p hp
    obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hp
    simp
  intro w hw h
  obtain ⟨⟨d, b⟩, rfl⟩ := code.surjective w
  have hdc : d = c := by simpa using h.1
  subst d
  let v : entries E c := ⟨b, hw⟩
  exact hr v (by simpa [v] using (h.2 _ (Finset.mem_image_of_mem _ (Finset.mem_univ v))))

theorem separate_many (he : ∀ c, (entries E c).Finite) (hf : D.Finite)
    (hd : Disjoint E D) : ∃ G, D ⊆ forbidden G ∧ Disjoint E (forbidden G) := by
  classical
  choose q hq hne using fun d : D ↦ separate_one he (disjoint_right.mp hd d.property)
  have := hf.fintype
  refine ⟨Finset.univ.image q, fun d hd ↦ ⟨_, Finset.mem_image_of_mem q
    (Finset.mem_univ ⟨d, hd⟩), hq _⟩, disjoint_left.mpr ?_⟩
  rintro z hz ⟨p, hp, hm⟩
  obtain ⟨d, _, rfl⟩ := Finset.mem_image.mp hp
  exact hne d _ hz hm

end TopologyByExample.ScottGame.Tower
