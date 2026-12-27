/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Miller.Tree
public import TopologyByExample.Forcing.Model.Reachability
public import TopologyByExample.Forcing.PPoint.Basic
public import TopologyByExample.Forcing.PPoint.Diagonal
public import TopologyByExample.Forcing.PPoint.Limit
public import TopologyByExample.Forcing.Proper.CountableWitnesses
public import TopologyByExample.Forcing.Sequence.Finite
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.MartinAxiom.Hechler
import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
import TopologyByExample.Forcing.MartinAxiom.Towers
import TopologyByExample.Forcing.MartinAxiom.Unions

/-!
# Approximations to a colour along steps of Miller forcing

Given a P-point and a name for a set of natural numbers, each Miller condition has an approximation
to the colour of almost all bits in an ultrafilter set. A step from a condition to one of its
successors chooses the best further approximation. A single pseudointersection in the P-point works
for the countably many conditions reached by such steps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Successor steps between Miller conditions -/

namespace MillerPPoint

variable {R S T r s t k : ZFSet.{u}}

/-- An edge from R to S uses index k at the stem of R, then allows
an arbitrary gap before the stem of S. -/
def Step (R k S : ZFSet.{u}) : Prop :=
  S ⊆ R ∧ ∃ r ∈ R, IsMillerStem R r ∧ ∃ s ∈ S, IsMillerStem S s ∧
    ∃ w ∈ S, w = snoc r k ∧ w ⊆ s

theorem definable_step : Definable3 M Step :=
  (PureDelta0.subset 2 0).toDefinablePred.and (DefinablePred.bex trans 0
    ((DefinablePred.millerStem 1 0).and (DefinablePred.bex trans 3
      ((DefinablePred.millerStem 4 0).and (DefinablePred.bex trans 4
        (((PureDelta0.isSnoc 2 4 0).and (PureDelta0.subset 0 1)).toDefinablePred))))))

theorem Step.of_cone (hR : IsMillerTree M R) (hr : IsMillerStem R r)
    (hm : snoc r k ∈ R) (hs : (millerPoset M).Le S (subtreeAt R (snoc r k))) :
    Step R k S := by
  obtain ⟨hS, hT, hsub⟩ := millerPoset_le_iff.mp hs
  obtain ⟨s, hs⟩ := hS.exists_stem
  have hw : snoc r k ∈ subtreeAt R (snoc r k) :=
    ZFSet.mem_sep.mpr ⟨hm, .inl fun _ hx ↦ hx⟩
  have hc := (hs.2.2.mono hsub).above_trunk hT.2.1 (hsub hs.1) hw
    (fun _ hx ↦ (ZFSet.mem_sep.mp hx).2)
  exact ⟨fun _ hx ↦ (ZFSet.mem_sep.mp (hsub hx)).1, r, hr.1, hr, s, hs.1, hs, _,
    hS.prefix_mem hs.1 (hR.2.1 hm) hc, rfl, hc⟩

omit [TransitiveModel M]

theorem Step.descend (h : Step R k S) (hS : IsMillerTree M S)
    (hT : IsMillerTree M T) (hts : T ⊆ S) : Step R k T := by
  obtain ⟨hsr, r, hr, hr', s, -, hs, w, hw, he, hws⟩ := h
  obtain ⟨t, ht⟩ := hT.exists_stem
  have hwt : w ⊆ t := fun _ hx ↦ ht.subset_of_tree_subset hS.2.1 hts hs (hws hx)
  exact ⟨fun _ hx ↦ hsr (hts hx), r, hr, hr', t, ht.1, ht, w,
    hT.prefix_mem ht.1 (hS.2.1 hw) hwt, he, hwt⟩

theorem Step.child (h : Step R k S) (hR : IsMillerTree M R)
    (hS : IsMillerTree M S) (hr : IsMillerStem R r) (hs : IsMillerStem S s) :
    snoc r k ⊆ s := by
  obtain ⟨_, r', -, hr', s', -, hs', w, -, rfl, hw⟩ := h
  rw [hr.unique hR.2.1 hr', hs.unique hS.2.1 hs']
  exact hw

theorem Step.longer (h : Step R k S) (hR : IsMillerTree M R)
    (hS : IsMillerTree M S) (hr : IsMillerStem R r) (hs : IsMillerStem S s) :
    dom r ∈ dom s :=
  mem_dom.mpr ⟨k, h.child hR hS hr hs (mem_snoc.mpr (.inl rfl))⟩

end MillerPPoint

/-! ### Paths of Miller conditions -/

namespace MillerPPoint

/-- An internal family reached from one condition, with at most one
step at a given child index of each stem. -/
structure Family (M : Set ZFSet.{u}) [TransitiveModel M] (T C : ZFSet.{u})
    (E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  internal : C ∈ M
  root : T ∈ C
  tree : ∀ ⦃R⦄, R ∈ C → IsMillerTree M R
  parent : ∀ ⦃R⦄, R ∈ C → R = T ∨ ∃ P ∈ C, ∃ k ∈ ZFSet.omega, E P k R
  step : ∀ ⦃R k S⦄, E R k S → Step R k S
  det : ∀ ⦃R k S V⦄, E R k S → E R k V → S = V

/-- A path inside C, oriented from weaker to stronger. -/
inductive Route (C : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) :
    ZFSet.{u} → ZFSet.{u} → Prop where
  | nil {R} (hr : R ∈ C) : Route C E R R
  | cons {R k S V} (hr : R ∈ C) (hk : k ∈ ZFSet.omega)
      (he : E R k S) (tail : Route C E S V) : Route C E R V

variable {R S T C V W k r s v w : ZFSet.{u}}
  {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

theorem Route.start (p : Route C E R S) : R ∈ C := by cases p <;> assumption

theorem Route.snoc_step (p : Route C E R S) (hk : k ∈ ZFSet.omega)
    (he : E S k V) (hv : V ∈ C) : Route C E R V := by
  induction p with
  | nil hr => exact .cons hr hk he (.nil hv)
  | cons hr hj h _ ih => exact .cons hr hj h (ih he)

namespace Family

variable (h : Family M T C E)

include h

theorem below (p : Route C E R S) : S ⊆ R := by
  induction p with
  | nil => exact fun _ hx ↦ hx
  | cons _ _ e _ ih => exact fun _ hx ↦ (h.step e).1 (ih hx)

theorem path (hr : R ∈ C) : Route C E T R := by
  obtain ⟨r, hs⟩ := (h.tree hr).exists_stem
  generalize hn : dom r = n
  induction n using ZFSet.inductionOn generalizing R r with
  | h n ih =>
    rcases h.parent hr with rfl | ⟨P, hp, k, hk, he⟩
    · exact .nil h.root
    obtain ⟨p, hsp⟩ := (h.tree hp).exists_stem
    have hd := (h.step he).longer (h.tree hp) (h.tree hr) hsp hs
    exact (ih (dom p) (hn ▸ hd) hp p hsp rfl).snoc_step hk he hr

/-- Two paths from a common root either extend one another, or diverge
at different immediate successors of the stem of a common state. -/
theorem compare (p : Route C E R V) (q : Route C E R W)
    (hv : IsMillerStem V v) (hw : IsMillerStem W w) :
    Route C E V W ∨ Route C E W V ∨
      ∃ S ∈ C, ∃ s, IsMillerStem S s ∧ ∃ i j, i ≠ j ∧ snoc s i ⊆ v ∧ snoc s j ⊆ w := by
  induction p with
  | nil => exact .inl q
  | @cons R k P V hr hk he tail ih =>
    cases q with
    | nil => exact .inr (.inl (.cons hr hk he tail))
    | @cons _ j Q _ _ _ he' rest =>
      by_cases heq : k = j
      · subst j
        obtain rfl := h.det he he'
        exact ih rest hv
      obtain ⟨r, hs⟩ := (h.tree hr).exists_stem
      obtain ⟨a, ha⟩ := (h.tree tail.start).exists_stem
      obtain ⟨b, hb⟩ := (h.tree rest.start).exists_stem
      have h1 := (h.step he).child (h.tree hr) (h.tree tail.start) hs ha
      have h2 := (h.step he').child (h.tree hr) (h.tree rest.start) hs hb
      have h3 := hv.subset_of_tree_subset (h.tree tail.start).2.1 (h.below tail) ha
      have h4 := hw.subset_of_tree_subset (h.tree rest.start).2.1 (h.below rest) hb
      exact .inr (.inr ⟨R, hr, r, hs, k, j, heq, fun _ hx ↦ h3 (h1 hx),
        fun _ hx ↦ h4 (h2 hx)⟩)

theorem path_eq (p : Route C E R V) (hr : IsMillerStem R r)
    (hv : IsMillerStem V v) (hs : v ⊆ r) : R = V := by
  cases p with
  | nil => rfl
  | cons hr' _ he tail =>
    obtain ⟨a, ha⟩ := (h.tree tail.start).exists_stem
    have hd := (h.step he).longer (h.tree hr') (h.tree tail.start) hr ha
    have h1 := hv.subset_of_tree_subset (h.tree tail.start).2.1 (h.below tail) ha
    exact (ZFSet.mem_irrefl (dom r) (finSeqs_subset_dom_of_subset hs
      (finSeqs_subset_dom_of_subset h1 hd))).elim

theorem follows (hv : V ∈ C) (hw : W ∈ C)
    (hv' : IsMillerStem V v) (hw' : IsMillerStem W w) (hvw : v ⊆ w) : Route C E V W := by
  rcases h.compare (h.path hv) (h.path hw) hv' hw' with p | p | ⟨_, -, s, -, i, j, hn, hi, hj⟩
  · exact p
  · exact h.path_eq p hw' hv' hvw ▸ Route.nil hw
  exact (hn (snoc_index_eq_of_subset ((h.tree hw).2.1 hw'.1) (fun _ hx ↦ hvw (hi hx)) hj)).elim

/-- Distinct reachable states have distinct stems. -/
theorem unique (hv : V ∈ C) (hw : W ∈ C)
    (hv' : IsMillerStem V v) (hw' : IsMillerStem W v) : V = W :=
  h.path_eq (h.follows hv hw hv' hw' (fun _ hx ↦ hx)) hv' hw' (fun _ hx ↦ hx)

/-- The stem map embeds the reachable states into the finite sequences. -/
theorem countable : IsCountableIn M C := by
  have hd : Definable2 M IsMillerStem := DefinablePred.millerStem 0 1
  have hf : finSeqs ZFSet.omega ∈ M := finSeqs_mem_of_mem omega_mem
  have he : ∀ V ∈ C, ∃ v ∈ finSeqs ZFSet.omega, IsMillerStem V v := by
    intro V hv
    obtain ⟨v, hs⟩ := (h.tree hv).exists_stem
    exact ⟨v, (h.tree hv).2.1 hs.1, hs⟩
  obtain ⟨f, hm, hF, hs⟩ := exists_selector_of_definable h.internal hf hd he
  refine isCountableIn_of_hasInjectionIn h.internal hf ⟨f, hm, hF, ?_⟩
    isCountableIn_finSeqs_omega
  intro V hv W hw x _ hx hy
  have h1 := hs V hv
  have h2 := hs W hw
  rw [apply_eq_of_mem (isFunction_of_isFunc hF) hx] at h1
  rw [apply_eq_of_mem (isFunction_of_isFunc hF) hy] at h2
  exact h.unique hv hw h1 h2

end Family

end MillerPPoint

/-! ### Ground-model approximations by ultrafilter limits

Take the ultrafilter limit of a table of bit values, then use the
ultrafilter once more to keep one colour of that limit. Each finite
segment of the retained colour is realized arbitrarily late. -/

namespace IsPPointIn

variable {U B : ZFSet.{u}} {Q : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem finite_hits (hu : IsPPointIn M U)
    (h : ∀ i ∈ B, ∃ A ∈ U, ∀ m ∈ A, Q i m)
    (n : ℕ) : ∃ A ∈ U, ∀ m ∈ A, ∀ i ∈ B, i ∈ zfNat n → Q i m := by
  induction n with
  | zero => exact ⟨_, hu.omega_mem, fun _ _ i _ hi ↦ (ZFSet.notMem_empty i hi).elim⟩
  | succ j ih =>
    obtain ⟨A, ha, hm⟩ := ih
    by_cases hb : zfNat j ∈ B
    · obtain ⟨C, hc, hq⟩ := h _ hb
      refine ⟨_, hu.inter ha hc, fun m hmc i hi hij ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hij with rfl | hij
      · exact hq m (ZFSet.mem_inter.mp hmc).2
      exact hm m (ZFSet.mem_inter.mp hmc).1 i hi hij
    refine ⟨A, ha, fun m hma i hi hij ↦ hm m hma i hi ?_⟩
    exact (ZFSet.mem_insert_iff.mp hij).resolve_left (fun he ↦ hb (he ▸ hi))

private theorem arbitrarily_late (hu : IsPPointIn M U)
    (h : ∀ i ∈ B, ∃ A ∈ U, ∀ m ∈ A, Q i m) :
    ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ ∀ i ∈ B, i ∈ n → Q i m := by
  intro n hn
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨A, ha, hm⟩ := hu.finite_hits h j
  obtain ⟨m, hma, hl⟩ := (hu.infinite ha).2 _ hn
  exact ⟨m, hu.subset ha hma, hl, hm m hma⟩

/-- Arbitrarily late columns of a two-coloured table realize each finite
initial segment of a fixed ultrafilter member in one colour. -/
theorem finite_segments (hu : IsPPointIn M U) (hQ : Definable2 M Q) :
    (∃ B ∈ U, ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ ∀ i ∈ B, i ∈ n → Q i m) ∨
    (∃ B ∈ U, ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ ∀ i ∈ B, i ∈ n → ¬ Q i m) := by
  have hw : ZFSet.omega ∈ M := TransitiveModel.omega_mem
  let R (i) := ∃ A ∈ U, ∀ m ∈ ZFSet.omega, m ∈ A ↔ Q i m
  have hr : Definable1 M R := DefinablePred.bex_const trans hu.mem
    (DefinablePred.ball_const trans hw ((DefinablePred.mem TransitiveModel.nonempty 0 1).iff
      (hQ.reindex (fun | 0 => 2 | _ => 0))))
  rcases hu.dichotomy (sep_mem_of_definable hr hw) ZFSet.sep_subset with h | h
  · refine .inl ⟨_, h, hu.arbitrarily_late fun i hi ↦ ?_⟩
    obtain ⟨-, A, ha, ha'⟩ := ZFSet.mem_sep.mp hi
    exact ⟨A, ha, fun m hm ↦ (ha' m (hu.subset ha hm)).mp hm⟩
  refine .inr ⟨_, h, hu.arbitrarily_late fun i hi ↦ ?_⟩
  obtain ⟨hi, hn⟩ := ZFSet.mem_sdiff.mp hi
  have hd : Definable1 M (Q i) := hQ.spec (trans hw hi)
  rcases hu.dichotomy (sep_mem_of_definable hd hw) ZFSet.sep_subset with ha | ha
  · exact (hn (ZFSet.mem_sep.mpr ⟨hi, _, ha, fun _ hm ↦
      ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hm, h⟩⟩⟩)).elim
  exact ⟨_, ha, fun _ hm h ↦ (ZFSet.mem_sdiff.mp hm).2
    (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sdiff.mp hm).1, h⟩)⟩

end IsPPointIn

/-! ### Approximating a colour below a Miller split -/

namespace MillerPPoint

open PPointLimit

variable {R T n U D E B : ZFSet.{u}}

/-- At arbitrarily high successor indices, finite parts of B can be
covered in D. -/
def Approx (M : Set ZFSet.{u}) [TransitiveModel M] (D R B : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, n ⊆ k ∧
    ∃ V ∈ millerP M, Step R k V ∧ Covers D V B n

theorem definable_approx (hd : D ∈ M) : Definable2 M (Approx M D) :=
  DefinablePred.ball_const trans omega_mem (DefinablePred.bex_const trans omega_mem
    ((PureDelta0.subset 1 0).toDefinablePred.and (DefinablePred.bex_const trans millerP_mem
      ((definable_step.reindex (fun | 0 => 3 | 1 => 1 | _ => 0)).and
        ((definable_covers hd).reindex (fun | 0 => 0 | 1 => 4 | _ => 2))))))

private def Both (D E n V : ZFSet.{u}) : Prop :=
  ∀ i ∈ n, ZFSet.pair V i ∈ D ∨ ZFSet.pair V i ∈ E

private theorem both (h : Decisions (millerPoset M) D E) (hn : n ∈ ZFSet.omega)
    (ht : T ∈ millerP M) : ∃ V, (millerPoset M).Le V T ∧ Both D E n V := by
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
  clear hn
  induction j with
  | zero => exact ⟨T, .refl ht, fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
  | succ j ih =>
    obtain ⟨V, hv, hb⟩ := ih
    obtain ⟨W, hw, hd⟩ := h.dense hv.mem_left (zfNat_mem_omega j)
    refine ⟨W, hw.trans hv, fun i hi ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact hd
    exact (hb _ hi).imp (h.yes.mono hw) (h.no.mono hw)

private def Pick (D E R n V : ZFSet.{u}) : Prop :=
  (∃ k ∈ ZFSet.omega, n ⊆ k ∧ Step R k V) ∧ Both D E n V

private theorem choice_sequence (h : Decisions (millerPoset M) D E) (hr : IsMillerTree M R) :
    ∃ f ∈ M, ZFSet.IsFunc ZFSet.omega (millerP M) f ∧
      ∀ n ∈ ZFSet.omega, Pick D E R n (apply f n) := by
  have hd : Definable2 M (Pick D E R) :=
    (DefinablePred.bex_const trans omega_mem ((PureDelta0.subset 1 0).toDefinablePred.and
      ((definable_step (M := M)).reindex (fun | 0 => 0 | 1 => 1 | _ => 3) |>.spec hr.1))).and
      (Delta0Pred.ball trans 0 ((Delta0Pred.pair_mem_const trans nonempty h.yes.mem 2 0).or
        (Delta0Pred.pair_mem_const trans nonempty h.no.mem 2 0))).toDefinable
  apply exists_selector_of_definable omega_mem millerP_mem hd
  intro n hn
  obtain ⟨r, hr'⟩ := hr.exists_stem
  obtain ⟨k, hk, hnk, hm⟩ := hr'.2.2 n hn
  obtain ⟨V, hv, hh⟩ := both h hn (mem_millerP.mpr (hr.subtree hm))
  exact ⟨V, hv.mem_left, ⟨k, hk, (isOrdinal_omega.mem hk).isTransitive _ hnk,
    Step.of_cone hr hr' hm hv⟩, hh⟩

/-- At every condition at least one of the two colours admits a
ground-model ultrafilter member as an approximation. -/
theorem exists_approx (hu : IsPPointIn M U) (h : Decisions (millerPoset M) D E)
    (hr : IsMillerTree M R) : (∃ B ∈ U, Approx M D R B) ∨ (∃ B ∈ U, Approx M E R B) := by
  obtain ⟨f, hf, hF, hp⟩ := choice_sequence h hr
  let Q (i m) := ∃ V ∈ millerP M, ZFSet.pair m V ∈ f ∧ ZFSet.pair V i ∈ D
  have hd : Definable2 M Q := (Delta0Pred.bex_const trans millerP_mem
    ((Delta0Pred.pair_mem_const trans nonempty hf 2 0).and
      (Delta0Pred.pair_mem_const trans nonempty h.yes.mem 0 1))).toDefinable
  have hq (i m) (hm : m ∈ ZFSet.omega) : Q i m ↔ ZFSet.pair (apply f m) i ∈ D := by
    constructor
    · rintro ⟨V, -, hV, h'⟩
      rwa [apply_eq_of_mem (isFunction_of_isFunc hF) hV]
    exact fun h' ↦ ⟨_, apply_mem_codomain hF hm,
      pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hm), h'⟩
  rcases hu.finite_segments hd with ⟨B, hb, h'⟩ | ⟨B, hb, h'⟩
  · refine .inl ⟨B, hb, fun n hn ↦ ?_⟩
    obtain ⟨m, hm, hnm, hc⟩ := h' n hn
    obtain ⟨k, hk, hmk, he⟩ := (hp m hm).1
    exact ⟨k, hk, fun _ hx ↦ hmk ((isOrdinal_omega.mem hm).isTransitive _ hnm hx),
      _, apply_mem_codomain hF hm, he, fun i hi hin ↦ (hq i m hm).mp (hc i hi hin)⟩
  refine .inr ⟨B, hb, fun n hn ↦ ?_⟩
  obtain ⟨m, hm, hnm, hc⟩ := h' n hn
  obtain ⟨⟨k, hk, hmk, he⟩, hh⟩ := hp m hm
  have hs := (isOrdinal_omega.mem hm).isTransitive _ hnm
  exact ⟨k, hk, fun _ hx ↦ hmk (hs hx), _, apply_mem_codomain hF hm, he,
    fun i hi hin ↦ (hh _ (hs hin)).resolve_left fun h' ↦ hc i hi hin ((hq i m hm).mpr h')⟩

end MillerPPoint

/-! ### Choosing the best finite approximations at Miller successors

Fix one approximation set for each condition in a dense family.
At an available child k choose a further condition in the family that
covers as much as possible of the parent's approximation through the
first k bits. -/

namespace MillerPPoint

open PPointLimit

variable {U X D b R V k B : ZFSet.{u}}

/-- Close a definable selection of steps inside an internal set of trees. -/
theorem reachable {T : ZFSet.{u}} {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hx : X ∈ M) (ht : T ∈ X)
    (hp : ∀ R ∈ X, IsMillerTree M R) (he : Definable3 M E)
    (hs : ∀ ⦃R k V⦄, E R k V → Step R k V)
    (hd : ∀ ⦃R k V W⦄, E R k V → E R k W → V = W) :
    ∃ C, Family M T C E ∧ C ⊆ X ∧
      ∀ R ∈ C, ∀ k ∈ ZFSet.omega, ∀ V ∈ X, E R k V → V ∈ C := by
  have hd' : Definable2 M (fun R V ↦ ∃ k ∈ ZFSet.omega, E R k V) :=
    DefinablePred.bex_const trans omega_mem (he.reindex (fun | 0 => 1 | 1 => 0 | _ => 2))
  obtain ⟨C, hc, hsub, hr⟩ := exists_reachable_mem hx ht hd'
  exact ⟨C, ⟨hc, (hr _ ht).mpr (.inl rfl), fun _ h ↦ hp _ (hsub h),
    fun _ h ↦ (hr _ (hsub h)).mp h, hs, hd⟩, hsub,
    fun R hR k hk _ hV he' ↦ (hr _ hV).mpr (.inr ⟨R, hR, k, hk, he'⟩)⟩

/-- Among the states reachable using k, V covers every initial
segment of length at most k that another candidate covers. -/
def Best (X D B R k V : ZFSet.{u}) : Prop :=
  Step R k V ∧ ∀ n ∈ ZFSet.omega, n ⊆ k →
    (∃ W ∈ X, Step R k W ∧ Covers D W B n) → Covers D V B n

theorem exists_best (hk : k ∈ ZFSet.omega) (hv : V ∈ X) (he : Step R k V) :
    ∃ W ∈ X, Best X D B R k W := by
  suffices aux : ∀ j : ℕ, ∃ W ∈ X, Step R k W ∧ ∀ n ∈ ZFSet.omega, n ⊆ zfNat j →
      (∃ Y ∈ X, Step R k Y ∧ Covers D Y B n) → Covers D W B n by
    obtain ⟨j, hj⟩ := mem_omega_iff.mp hk
    simpa only [Best, ← hj] using aux j
  intro j
  induction j with
  | zero =>
    refine ⟨V, hv, he, fun _ _ hz _ i _ hi ↦ (ZFSet.notMem_empty i (hz hi)).elim⟩
  | succ j ih =>
    by_cases hx : ∃ Y ∈ X, Step R k Y ∧ Covers D Y B (zfNat (j + 1))
    · obtain ⟨Y, hy, hs, hc⟩ := hx
      exact ⟨Y, hy, hs, fun _ _ hn _ i hi h ↦ hc i hi (hn h)⟩
    obtain ⟨W, hw, hs, hc⟩ := ih
    refine ⟨W, hw, hs, fun n hn hl hx' ↦ ?_⟩
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hn
    rcases Nat.eq_or_lt_of_le (zfNat_subset_iff.mp hl) with h | h
    · exact (hx (h ▸ hx')).elim
    exact hc _ hn (zfNat_subset_iff.mpr (Nat.le_of_lt_succ h)) hx'

theorem definable_best (hu : U ∈ M) (hx : X ∈ M) (hd : D ∈ M) (hb : b ∈ M) :
    Definable3 M (fun R k V ↦ ∃ B ∈ U, ZFSet.pair R B ∈ b ∧ Best X D B R k V) := by
  have hs := definable_step (M := M)
  have hc := definable_covers hd
  have hh : DefinablePred M (fun ρ ↦ ∃ W ∈ X, Step (ρ 2) (ρ 3) W ∧
      Covers D W (ρ 1) (ρ 0)) :=
    DefinablePred.bex_const trans hx ((hs.reindex (fun | 0 => 3 | 1 => 4 | _ => 0)).and
      (hc.reindex (fun | 0 => 0 | 1 => 2 | _ => 1)))
  exact DefinablePred.bex_const trans hu
    ((Delta0Pred.pair_mem_const trans nonempty hb 1 0).toDefinable.and
      ((hs.reindex (· + 1)).and (DefinablePred.ball_const trans omega_mem
        ((PureDelta0.subset 0 3).toDefinablePred.imp
          (hh.imp (hc.reindex (fun | 0 => 4 | 1 => 1 | _ => 0)))))))

/-- Coverage converges along unboundedly many choices of child. -/
def Converges (C D b : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ R ∈ C, ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, n ⊆ k ∧
    ∃ V ∈ C, E R k V ∧ Covers D V (apply b R) n

/-- A dense family of approximations supplies a countable branching
family whose edges cover arbitrarily long initial segments. -/
theorem choose_family {T : ZFSet.{u}} (hu : IsPPointIn M U)
    (hd : Table (millerPoset M) D) (hx : X ∈ M) (ht : T ∈ X)
    (hsub : X ⊆ millerP M) (happ : ∀ R ∈ X, ∃ B ∈ U, Approx M D R B)
    (hdense : ∀ R ∈ X, ∀ V, (millerPoset M).Le V R →
      ∃ W ∈ X, (millerPoset M).Le W V) :
    ∃ C, ∃ b ∈ M, ZFSet.IsFunc X U b ∧ C ⊆ X ∧
      ∃ E, Definable3 M E ∧ Family M T C E ∧ Converges C D b E := by
  have hw : ZFSet.omega ∈ M := omega_mem
  obtain ⟨b, hb, hF, ha⟩ := exists_selector_of_definable hx hu.mem
    (definable_approx hd.mem) happ
  obtain ⟨E, he, hs, hdet, hsel⟩ := exists_definable_pair_selector hx hw hx
    (definable_best hu.mem hx hd.mem hb)
  obtain ⟨C, hc, hcx, hclosed⟩ := reachable hx ht (fun _ hr ↦ mem_millerP.mp (hsub hr))
    he (fun _ _ _ h ↦ by obtain ⟨_, -, -, h'⟩ := hs _ _ _ h; exact h'.1)
    (fun _ _ _ _ ↦ hdet _ _ _ _)
  refine ⟨C, b, hb, hF, hcx, E, he, hc, fun R hr n hn ↦ ?_⟩
  obtain ⟨k, hk, hl, V, hv, hstep, hcov⟩ := ha R (hcx hr) n hn
  have hvr := millerPoset_le_iff.mpr ⟨mem_millerP.mp hv, hc.tree hr, hstep.1⟩
  obtain ⟨W, hW, hWV⟩ := hdense _ (hcx hr) V hvr
  have hstep' := hstep.descend (mem_millerP.mp hv) (mem_millerP.mp (hsub hW))
    (millerPoset_le_iff.mp hWV).2.2
  obtain ⟨Y, hy, hbest⟩ := exists_best (D := D) (B := apply b R) hk hW hstep'
  have hB := apply_mem_codomain hF (hcx hr)
  have hpair := pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hcx hr)
  obtain ⟨Z, hz, hZ⟩ := hsel R (hcx hr) k hk ⟨Y, hy, _, hB, hpair, hbest⟩
  obtain ⟨B, _, hp, hZ'⟩ := hs R k Z hZ
  refine ⟨k, hk, hl, Z, hclosed R hr k hk Z hz hZ, hZ, ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hF) hp] at hZ'
  exact hZ'.2 n hn hl ⟨W, hW, hstep', fun i hi hin ↦ hd.mono hWV (hcov i hi hin)⟩

end MillerPPoint

/-! ### Diagonalization across the countable family of Miller conditions

The P-point diagonal gives arbitrarily long successful approximations at each state.
A single pseudointersection works simultaneously at all reachable states. -/

namespace MillerPPoint

open PPointLimit

variable {U X T C D b R : ZFSet.{u}} {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A transition covering the first n bits of the current approximation
and leading to a state with approximation B'. -/
def Move (U C D b : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (R n B' : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, n ⊆ k ∧ ∃ V ∈ C, E R k V ∧
    (∃ B ∈ U, ZFSet.pair R B ∈ b ∧ Covers D V B n) ∧ ZFSet.pair V B' ∈ b

theorem definable_move (hu : U ∈ M) (hc : C ∈ M) (hd : D ∈ M) (hb : b ∈ M)
    (he : Definable3 M E) : Definable3 M (Move U C D b E) :=
  DefinablePred.bex_const trans omega_mem ((PureDelta0.subset 2 0).toDefinablePred.and
    (DefinablePred.bex_const trans hc
      ((he.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).and
        ((DefinablePred.bex_const trans hu
          ((Delta0Pred.pair_mem_const trans nonempty hb 3 0).toDefinable.and
            ((definable_covers hd).reindex (fun | 0 => 1 | 1 => 0 | _ => 4)))).and
          (Delta0Pred.pair_mem_const trans nonempty hb 0 4).toDefinable))))

/-- Arbitrarily long approximations end at a state whose approximation
contains the tail of Y starting at the length of the approximation. -/
def Frequent (U C D b : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (R Y : ZFSet.{u}) : Prop :=
  ∀ N ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, N ⊆ n ∧ ∃ B' ∈ U,
    Move U C D b E R n B' ∧ ∀ i ∈ Y, n ⊆ i → i ∈ B'

theorem definable_frequent (hu : U ∈ M) (hc : C ∈ M) (hd : D ∈ M) (hb : b ∈ M)
    (he : Definable3 M E) : Definable2 M (Frequent U C D b E) :=
  DefinablePred.ball_const trans omega_mem (DefinablePred.bex_const trans omega_mem
    ((PureDelta0.subset 1 0).toDefinablePred.and
      (DefinablePred.bex_const trans hu
        (((definable_move hu hc hd hb he).reindex (fun | 0 => 3 | 1 => 1 | _ => 0)).and
          (DefinablePred.ball trans 4 ((PureDelta0.subset 2 0).toDefinablePred.imp
            (DefinablePred.mem nonempty 0 1)))))))

theorem exists_frequent (hu : IsPPointIn M U) (hc : C ∈ M) (hd : D ∈ M) (hb : b ∈ M)
    (hF : ZFSet.IsFunc X U b) (hcx : C ⊆ X) (he : Definable3 M E)
    (hconv : Converges C D b E) (hr : R ∈ C) :
    ∃ Y ∈ U, Frequent U C D b E R Y := by
  have hm : Definable2 M (Move U C D b E R) :=
    (definable_move hu.mem hc hd hb he).spec (trans hc hr)
  have hp (V) (hv : V ∈ C) : ZFSet.pair V (apply b V) ∈ b :=
    pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hcx hv)
  have hh : ∀ n ∈ ZFSet.omega, ∃ B' ∈ U, Move U C D b E R n B' := by
    intro n hn
    obtain ⟨k, hk, hl, V, hv, h, hc'⟩ := hconv R hr n hn
    exact ⟨_, apply_mem_codomain hF (hcx hv), k, hk, hl, V, hv, h,
      ⟨_, apply_mem_codomain hF (hcx hr), hp R hr, hc'⟩, hp V hv⟩
  obtain ⟨f, hf, hfn, hsel⟩ := exists_selector_of_definable omega_mem hu.mem hm hh
  obtain ⟨Y, hy, hh'⟩ := hu.diagonal hf hfn
  refine ⟨Y, hy, fun N hN ↦ ?_⟩
  obtain ⟨n, hn, hl, htail⟩ := hh' N hN
  exact ⟨n, hn, hl, _, apply_mem_codomain hfn hn, hsel n hn, htail⟩

/-- One set in the ultrafilter works, modulo finite exceptions,
for all the reachable diagonalizations. -/
theorem simultaneous (hu : IsPPointIn M U) (hd : D ∈ M) (hb : b ∈ M)
    (hF : ZFSet.IsFunc X U b) (hcx : C ⊆ X) (he : Definable3 M E)
    (h : Family M T C E) (hconv : Converges C D b E) :
    ∃ A ∈ U, A ⊆ apply b T ∧ ∀ R ∈ C, ∃ Y ∈ U,
      Frequent U C D b E R Y ∧ AlmostSubset A Y := by
  obtain ⟨g, hg, hG, hsel⟩ := exists_selector_of_definable h.internal hu.mem
    (definable_frequent hu.mem h.internal hd hb he)
    (fun _ ↦ exists_frequent hu h.internal hd hb hF hcx he hconv)
  have hcnt := countable_ran_of_isFunction hg (isFunction_of_isFunc hG)
    ((dom_eq_of_isFunc hG).symm ▸ h.countable)
  have hsub : ran g ⊆ U := by
    intro Y hy
    obtain ⟨_, hp⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hG.1 hp)).2
  obtain ⟨A, ha, htail⟩ := hu.pseudo (ran_mem hg) hsub hcnt
  refine ⟨A ∩ apply b T, hu.inter ha (apply_mem_codomain hF (hcx h.root)),
    fun _ hi ↦ (ZFSet.mem_inter.mp hi).2, fun R hr ↦ ?_⟩
  have hr' : apply g R ∈ ran g := mem_ran.mpr
    ⟨R, pair_apply_mem (isFunction_of_isFunc hG) ((dom_eq_of_isFunc hG).symm ▸ hr)⟩
  obtain ⟨N, hN, hh⟩ := htail _ hr'
  exact ⟨_, hsub hr', hsel R hr, N, hN, fun i hi ↦ hh i (ZFSet.mem_inter.mp hi).1⟩

end MillerPPoint

end TopologyByExample.Forcing
