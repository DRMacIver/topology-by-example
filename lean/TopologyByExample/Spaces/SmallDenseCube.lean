/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesGchCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CpExtraDensity

/-!
# A small dense subspace of a large Cantor cube

Let `C` be the Cantor cube of the functions `s : ℝ × ℕ → Bool`. The space consists of certain
functions `C → Bool`, with the topology of pointwise convergence, so it is a subspace of a Cantor
cube with `2 ^ 𝔠` coordinates. A function `f` belongs to it if there are a finite set `F` of reals
and a level `n` such that

* `f s` depends only on the values of `s` at the pairs `(x, i)` with `x ∈ F` and `i ≤ n`;
* for each `x ∈ F`, changing the value of `s` at `(x, n)` always changes `f s`.

These functions realise all finite patterns of values, so the space is dense. Density preserves the
cellularity of the cube and the character of each point that remains in the subspace. The second
condition keeps the space free of infinite compact sets.

This file was written by Codex (OpenAI's AI model) and rewritten by Claude (Anthropic's AI model),
working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Cardinal Function
open scoped Cardinal

namespace TopologyByExample.SmallDenseCube

open Cardinals

/-- The points of the Cantor cube of weight continuum. They index the coordinates of the space. -/
abbrev Coord : Type := ℝ × ℕ → Bool

/-- Change the value of `s` at `p`. -/
noncomputable def flip (p : ℝ × ℕ) (s : Coord) : Coord := update s p (!s p)

/-- The value of `f` depends only on the values of its argument on `K`. -/
def DependsOnly (K : Finset (ℝ × ℕ)) (f : Coord → Bool) : Prop :=
  ∀ s t : Coord, (∀ p ∈ K, s p = t p) → f s = f t

/-- Every change of the argument at `p` changes the value of `f`. -/
def Flips (p : ℝ × ℕ) (f : Coord → Bool) : Prop := ∀ s, f (flip p s) = !f s

/-- The function `f` depends only on the pairs `(x, i)` with `x ∈ F` and `i ≤ n`, and it changes
with each change at a pair `(x, n)`, `x ∈ F`. -/
def Twisted (F : Finset ℝ) (n : ℕ) (f : Coord → Bool) : Prop :=
  DependsOnly (F ×ˢ Finset.range (n + 1)) f ∧ ∀ x ∈ F, Flips (x, n) f

/-- The set of the twisted functions. -/
def carrier : Set (Coord → Bool) := {f | ∃ F n, Twisted F n f}

/-- The twisted functions with the topology of pointwise convergence. -/
abbrev Space : Type := ↥carrier

theorem flip_apply_ne {p q : ℝ × ℕ} (h : q ≠ p) (s : Coord) : flip p s q = s q :=
  update_of_ne h _ _

theorem flip_apply_self (p : ℝ × ℕ) (s : Coord) : flip p s p = !s p := update_self ..

/-- A function that changes with each change at `p` cannot be independent of `p`. -/
theorem Flips.mem {p : ℝ × ℕ} {f : Coord → Bool} (h : Flips p f) {K : Finset (ℝ × ℕ)}
    (hK : DependsOnly K f) : p ∈ K := by
  by_contra hp
  have he := hK (flip p fun _ ↦ false) (fun _ ↦ false) fun q hq ↦
    flip_apply_ne (fun e : q = p ↦ hp (e ▸ hq)) _
  rw [h] at he
  simp at he

/-- The parity of the number of the `x ∈ F` at which `s` has the value `true` on level `n`. -/
noncomputable def parity (F : Finset ℝ) (n : ℕ) (s : Coord) : Bool :=
  decide (∑ x ∈ F, (if s (x, n) then 1 else 0 : ZMod 2) = 1)

theorem parity_congr {F : Finset ℝ} {n : ℕ} {s t : Coord} (h : ∀ x ∈ F, s (x, n) = t (x, n)) :
    parity F n s = parity F n t := by
  unfold parity
  rw [Finset.sum_congr rfl fun x hx ↦ by rw [h x hx]]

theorem parity_flip {F : Finset ℝ} {x : ℝ} (hx : x ∈ F) (n : ℕ) (s : Coord) :
    parity F n (flip (x, n) s) = !parity F n s := by
  classical
  have hr : ∑ y ∈ F.erase x, (if flip (x, n) s (y, n) then 1 else 0 : ZMod 2) =
      ∑ y ∈ F.erase x, (if s (y, n) then 1 else 0 : ZMod 2) :=
    Finset.sum_congr rfl fun y hy ↦ by
      rw [flip_apply_ne fun e ↦ (Finset.ne_of_mem_erase hy) (congrArg Prod.fst e)]
  unfold parity
  rw [← Finset.add_sum_erase _ _ hx, ← Finset.add_sum_erase _ _ hx, hr, flip_apply_self]
  generalize ∑ y ∈ F.erase x, (if s (y, n) then 1 else 0 : ZMod 2) = z
  cases s (x, n) <;> revert z <;> decide

/-- Twisted functions realise every finite pattern of values, with as many reals as desired. -/
theorem exists_twisted (S : Finset Coord) (v : Coord → Bool) (m : ℕ) :
    ∃ F n f, Twisted F n f ∧ m ≤ F.card ∧ ∀ s ∈ S, f s = v s := by
  classical
  have hd (r : Coord × Coord) : ∃ p, r.1 ≠ r.2 → r.1 p ≠ r.2 p := by
    by_cases h : r.1 = r.2
    · exact ⟨0, fun hn ↦ (hn h).elim⟩
    · exact (Function.ne_iff.1 h).imp fun _ hp _ ↦ hp
  choose d hd using hd
  let E := (S ×ˢ S).image d
  obtain ⟨F, hEF, hF⟩ := Infinite.exists_superset_card_eq (E.image Prod.fst)
    (max m (E.image Prod.fst).card) (le_max_right _ _)
  let n := E.sup Prod.snd + 1
  let R (s t : Coord) : Prop := ∀ x ∈ F, ∀ i < n, s (x, i) = t (x, i)
  have hsep {s t : Coord} (hs : s ∈ S) (ht : t ∈ S) (h : R s t) : s = t := by
    by_contra hne
    have hE : d (s, t) ∈ E := Finset.mem_image_of_mem d (Finset.mk_mem_product hs ht)
    exact hd (s, t) hne (h _ (hEF (Finset.mem_image_of_mem _ hE)) _
      (Nat.lt_succ_of_le (Finset.le_sup (f := Prod.snd) hE)))
  let g (s : Coord) : Bool := decide (∃ r ∈ S, R r s ∧ (v r ^^ parity F n r) = true)
  have hg {s t : Coord} (h : R s t) : g s = g t := by
    refine decide_eq_decide.2 (exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦
      ⟨fun hr x hx i hi ↦ (hr x hx i hi).trans (h x hx i hi),
        fun hr x hx i hi ↦ (hr x hx i hi).trans (h x hx i hi).symm⟩)
  refine ⟨F, n, fun s ↦ g s ^^ parity F n s, ⟨fun s t h ↦ ?_, fun x hx s ↦ ?_⟩,
    hF ▸ le_max_left _ _, fun s hs ↦ ?_⟩
  · have h' (x) (hx : x ∈ F) (i) (hi : i < n + 1) : s (x, i) = t (x, i) :=
      h _ (Finset.mk_mem_product hx (Finset.mem_range.2 hi))
    change (g s ^^ parity F n s) = (g t ^^ parity F n t)
    rw [hg fun x hx i hi ↦ h' x hx i (by omega), parity_congr fun x hx ↦ h' x hx n (by omega)]
  · change (g (flip (x, n) s) ^^ parity F n (flip (x, n) s)) = !(g s ^^ parity F n s)
    rw [parity_flip hx, hg fun y _ i hi ↦
      flip_apply_ne (fun e ↦ hi.ne (congrArg Prod.snd e)) _, Bool.xor_not]
  · have : g s = (v s ^^ parity F n s) := by
      rw [Bool.eq_iff_iff]
      simp only [g, decide_eq_true_eq]
      constructor
      · rintro ⟨r, hr, hrs, h⟩
        rwa [← hsep hr hs hrs]
      · exact fun h ↦ ⟨s, hs, fun _ _ _ _ ↦ rfl, h⟩
    change (g s ^^ parity F n s) = v s
    rw [this, Bool.xor_assoc, Bool.xor_self, Bool.xor_false]

/-- The members of the space realise every finite pattern of values. -/
theorem exists_eqOn (S : Finset Coord) (v : Coord → Bool) :
    ∃ f : Space, ∀ s ∈ S, f.val s = v s := by
  obtain ⟨F, n, f, hf, -, h⟩ := exists_twisted S v 0
  exact ⟨⟨f, F, n, hf⟩, h⟩

/-- Sets described by finitely many coordinates form a neighbourhood base. -/
theorem mem_nhds_iff {f : Space} {U : Set Space} :
    U ∈ nhds f ↔ ∃ S : Finset Coord, ∀ g : Space, (∀ s ∈ S, g.val s = f.val s) → g ∈ U := by
  rw [nhds_subtype_eq_comap, Filter.mem_comap]
  constructor
  · rintro ⟨V, hV, hVU⟩
    rw [nhds_pi, Filter.mem_pi] at hV
    obtain ⟨I, hI, W, hW, h⟩ := hV
    refine ⟨hI.toFinset, fun g hg ↦ hVU (h fun s hs ↦ ?_)⟩
    rw [hg s (hI.mem_toFinset.2 hs)]
    exact mem_of_mem_nhds (hW s)
  · rintro ⟨S, hS⟩
    refine ⟨(S : Set Coord).pi fun s ↦ {f.val s}, set_pi_mem_nhds S.finite_toSet fun s _ ↦
      (isOpen_discrete _).mem_nhds rfl, fun g hg ↦ hS g fun s hs ↦ hg s hs⟩

/-- The space is dense in the cube. -/
theorem dense_carrier : Dense carrier := by
  intro f
  rw [mem_closure_iff_nhds]
  intro V hV
  rw [nhds_pi, Filter.mem_pi] at hV
  obtain ⟨I, hI, W, hW, h⟩ := hV
  obtain ⟨g, hg⟩ := exists_eqOn hI.toFinset f
  refine ⟨g.val, h fun s hs ↦ ?_, g.property⟩
  rw [hg s (hI.mem_toFinset.2 hs)]
  exact mem_of_mem_nhds (hW s)

/-- The cube has `2 ^ 𝔠` coordinates. -/
theorem mk_coord : #Coord = 2 ^ 𝔠 := by
  simp [Coord, mk_real]

/-- The ambient cube is the Cantor cube of weight `2 ^ 𝔠`. -/
theorem nonempty_homeomorph : Nonempty ((Coord → Bool) ≃ₜ CantorCube.{0} (2 ^ 𝔠)) := by
  obtain ⟨e⟩ := Cardinal.eq.1 (mk_coord.trans (mk_out _).symm)
  exact ⟨Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) e⟩

/-- The space is infinite, since it is dense in an infinite cube. -/
instance : Infinite Space := by
  have : Infinite Coord := by
    rw [← aleph0_le_mk_iff, mk_coord]
    exact aleph0_le_continuum.trans (cantor _).le
  exact dense_carrier.infinite.to_subtype

/-- Only finitely many functions depend on a given finite set of coordinates. -/
theorem finite_dependsOnly (K : Finset (ℝ × ℕ)) : {f | DependsOnly K f}.Finite := by
  classical
  let r (f : Coord → Bool) (u : K → Bool) : Bool :=
    f fun p ↦ if h : p ∈ K then u ⟨p, h⟩ else false
  refine Set.Finite.of_finite_image (f := r) (toFinite _) fun f hf g hg h ↦ funext fun s ↦ ?_
  have hs (p) (hp : p ∈ K) : s p = if h : p ∈ K then s p else false := by simp [hp]
  rw [hf s _ hs, hg s _ hs]
  exact congrFun h fun p ↦ s p

/-- The space has at most continuum many points. -/
theorem small : #Space ≤ 𝔠 := by
  have hc : carrier ⊆ ⋃ K : Finset (ℝ × ℕ), {f | DependsOnly K f} := fun f ⟨F, n, h⟩ ↦
    mem_iUnion.2 ⟨_, h.1⟩
  refine (mk_le_mk_of_subset hc).trans ((mk_iUnion_le _).trans ?_)
  have hK : #(Finset (ℝ × ℕ)) = 𝔠 := by simp [mk_real]
  rw [hK]
  exact (mul_le_mul' le_rfl (ciSup_le' fun K ↦
    ((finite_dependsOnly K).countable.le_aleph0).trans aleph0_le_continuum)).trans_eq
      continuum_mul_self

/-- The countable chain condition passes from the cube to the dense set. -/
theorem ccc : ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  apply cellularity_eq_aleph0_iff.mp
  exact (cellularity_dense_subtype dense_carrier).trans
    (cellularity_eq_aleph0_iff.mpr ccc_pi_of_separable)

/-- Every neighbourhood base in the subspace has to control all the coordinates. -/
theorem localCharacter_eq (x : Space) : localCharacter Space x = 2 ^ 𝔠 := by
  obtain ⟨e⟩ := nonempty_homeomorph
  rw [localCharacter_dense_subtype dense_carrier x, localCharacter_homeomorph e x.val,
    CantorCube.localCharacter_eq (aleph0_le_continuum.trans (cantor _).le)]

/-- No basis has size at most the continuum. -/
theorem large : ¬ WeightAtMostContinuum Space := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty Space)
  have hw : weight Space ≤ 𝔠 := (weight_le_iff aleph0_le_continuum).mpr h.out
  exact (cantor 𝔠).not_ge ((localCharacter_eq x).ge.trans
    ((localCharacter_le_character x).trans ((character_le_weight _).trans hw)))

end TopologyByExample.SmallDenseCube
