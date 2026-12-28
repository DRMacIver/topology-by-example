/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import Mathlib.Data.List.OfFn
import Mathlib.Order.Minimal
import Mathlib.Order.WellFoundedSet

/-!
# A uniform exponent in Galvin's box-power question

Index a π-base by a fixed cardinal and record, for each point, the set of indices
of members containing it. There is only a set of possible collections of these patterns.
For spaces having the same patterns, box Baireness transfers from any power of the
first space to each smaller power of the second. Thus if every space on which TWO
lacks a winning strategy has a non-Baire power, we need only one such exponent for
each collection of patterns. Their disjoint sum works uniformly.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Cardinal Set TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.GalvinBoxPowers

open Opit2Ch01To17

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {I J L : Type}

private abbrev Good (U : Set X) : Prop := IsOpen U ∧ U.Nonempty

private def history {n : ℕ} (p : Fin (n + 1) → Set X) := (List.ofFn p).reverse

omit [TopologicalSpace X] in
private theorem history_cons (n : ℕ) (p : Fin (n + 1) → Set X) :
    history p = p (Fin.last n) :: (List.ofFn (fun i ↦ p i.castSucc)).reverse := by
  rw [history, List.ofFn_succ']
  simp

omit [TopologicalSpace X] in
private theorem history_play (p : ℕ → Set X) (n : ℕ) :
    history (n := n) (fun i ↦ p i.val) = (List.range (n + 1)).reverse.map p := by
  have h (k : ℕ) : List.ofFn (fun i : Fin k ↦ p i.val) = (List.range k).map p := by
    apply List.ext_getElem
    · simp
    · intro i hi hi'
      simp
  rw [history, h, List.map_reverse]

/-- Convert reverse lists of moves into histories indexed by an initial segment. -/
private theorem strategy_iff :
    TwoWinsBM X ↔ EncyclopediaAndHandbook.TwoWinsBanachMazur X := by
  constructor
  · rintro ⟨τ, ht, hw⟩
    have response (l : List (Set X)) :
        ∃ V : Set X, (∀ U m, l = U :: m → Good U → Good V ∧ V ⊆ U) ∧
          ∀ n (p : Fin (n + 1) → Set X), (∀ i, Good (p i)) → history p = l → V = τ n p := by
      by_cases h : ∃ (n : ℕ) (p : Fin (n + 1) → Set X), (∀ i, Good (p i)) ∧ history p = l
      · obtain ⟨n, p, hp, rfl⟩ := h
        refine ⟨τ n p, ?_, ?_⟩
        · intro U m he _
          rw [history_cons] at he
          obtain ⟨rfl, -⟩ := List.cons.inj he
          obtain ⟨ho, hn, hs⟩ := ht n p hp
          exact ⟨⟨ho, hn⟩, hs⟩
        · intro k q _ he
          have hk := congrArg List.length he
          simp only [history, List.length_reverse, List.length_ofFn, Nat.succ.injEq] at hk
          subst k
          have he' : q = p := List.ofFn_injective (List.reverse_injective he)
          rw [he']
      · refine ⟨l.headD ∅, ?_, fun n p hp he ↦ (h ⟨n, p, hp, he⟩).elim⟩
        rintro U m rfl hu
        exact ⟨hu, Subset.rfl⟩
    choose σ hs he using response
    refine ⟨σ, fun l U ho hn ↦ ?_, ?_⟩
    · obtain ⟨⟨h₁, h₂⟩, h₃⟩ := hs _ U l rfl ⟨ho, hn⟩
      exact ⟨h₁, h₂, h₃⟩
    · intro p hp hplay
      have eq (n : ℕ) : σ ((List.range (n + 1)).reverse.map p) =
          τ n (fun i ↦ p i.val) :=
        he _ n _ (fun i ↦ hp i.val) (history_play p n)
      simp_rw [eq] at hplay ⊢
      exact hw p hp hplay
  · rintro ⟨σ, hs, hw⟩
    refine ⟨fun _ p ↦ σ (history p), ?_, ?_⟩
    · intro n p hp
      dsimp only
      rw [history_cons]
      exact hs _ _ (hp _).1 (hp _).2
    · intro p hp hplay
      simp_rw [history_play] at hplay ⊢
      exact hw p hp hplay

private theorem pi_family (X : Type) [TopologicalSpace X] :
    ∃ P : Set (Set X), (∀ U ∈ P, Good U) ∧
      (∀ V, Good V → ∃ U ∈ P, U ⊆ V) ∧ #P = topPiWeight X := by
  have h : {κ : Cardinal | ∃ P : Set (Set X), (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧
      (∀ V, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V) ∧ #P = κ}.Nonempty :=
    ⟨_, {U | Good U}, fun _ hu ↦ hu, fun V ho hn ↦ ⟨V, ⟨ho, hn⟩, Subset.rfl⟩, rfl⟩
  obtain ⟨P, hp, hr, he⟩ := csInf_mem h
  exact ⟨P, hp, fun V hv ↦ hr V hv.1 hv.2, he⟩

/-- A finite π-base lets TWO choose a minimal nonempty open set. -/
private theorem win_finite (h : topPiWeight X < ℵ₀) : TwoWinsBM X := by
  classical
  obtain ⟨P, hp, hr, he⟩ := pi_family X
  have hf : P.Finite := lt_aleph0_iff_finite.mp (he.trans_lt h)
  have pick (V : Set X) : ∃ U, Good V → Minimal (· ∈ {U ∈ P | U ⊆ V}) U := by
    by_cases hv : Good V
    · obtain ⟨U, hu⟩ := (hf.sep (· ⊆ V)).isPWO.exists_minimal (hr V hv)
      exact ⟨U, fun _ ↦ hu⟩
    · exact ⟨∅, fun hv' ↦ (hv hv').elim⟩
  choose f hs using pick
  refine ⟨fun n p ↦ f (p (Fin.last n)), ?_, ?_⟩
  · intro n p hg
    have hu := (hs _ (hg (Fin.last n))).1
    exact ⟨(hp _ hu.1).1, (hp _ hu.1).2, hu.2⟩
  · intro p hg hm
    have step (n : ℕ) : f (p (n + 1)) = f (p n) := by
      have hu := (hs _ (hg (n + 1))).1
      have hv := hs _ (hg n)
      have hc : f (p (n + 1)) ⊆ f (p n) := hu.2.trans (hm n)
      exact hc.antisymm (hv.2 ⟨hu.1, hc.trans hv.1.2⟩ hc)
    obtain ⟨x, hx⟩ := (hp _ (hs _ (hg 0)).1.1).2
    refine ⟨x, mem_iInter.mpr ?_⟩
    intro n
    change x ∈ f (p n)
    induction n with
    | zero => exact hx
    | succ n ih => rwa [step]

private abbrev box (r : I → Set X) : Set (I → X) := Set.pi univ r

private theorem open_box (r : I → Set X) (h : ∀ i, IsOpen (r i)) :
    @IsOpen _ (boxPowerTopology I X) (box r) :=
  GenerateOpen.basic _ ⟨r, h, rfl⟩

private theorem good_box (r : I → Set X) (h : ∀ i, Good (r i)) :
    @Good _ (boxPowerTopology I X) (box r) :=
  ⟨open_box r (fun i ↦ (h i).1),
    fun i ↦ (h i).2.choose, fun i _ ↦ (h i).2.choose_spec⟩

/-- Every nonempty box-open set contains a rectangle of nonempty open sets. -/
private theorem rectangle {W : Set (I → X)} (ho : @IsOpen _ (boxPowerTopology I X) W)
    (hn : W.Nonempty) : ∃ r : I → Set X, (∀ i, Good (r i)) ∧ box r ⊆ W := by
  let _ := boxPowerTopology I X
  let R : Set (Set (I → X)) := {s | ∃ r : I → Set X, (∀ i, IsOpen (r i)) ∧ s = box r}
  have hb : IsTopologicalBasis (insert Set.univ R) := by
    apply isTopologicalBasis_of_subbasis_of_inter (show boxPowerTopology I X = generateFrom R
      from rfl)
    rintro _ ⟨r, hr, rfl⟩ _ ⟨s, hs, rfl⟩
    exact ⟨fun i ↦ r i ∩ s i, fun i ↦ (hr i).inter (hs i), pi_inter_distrib.symm⟩
  obtain ⟨x, hx⟩ := hn
  obtain ⟨B, hB, hxB, hBW⟩ := hb.exists_subset_of_mem_open hx ho
  rcases hB with rfl | ⟨r, hr, rfl⟩
  · exact ⟨fun _ ↦ univ, fun i ↦ ⟨isOpen_univ, x i, trivial⟩, (subset_univ _).trans hBW⟩
  · exact ⟨r, fun i ↦ ⟨hr i, x i, hxB i trivial⟩, hBW⟩

/-- A strategy for TWO can be played independently in each coordinate, choosing ONE's
next rectangle inside the next dense open set. -/
private theorem box_baire (h : TwoWinsBM X) (I : Type) :
    @BaireSpace (I → X) (boxPowerTopology I X) := by
  let _ := boxPowerTopology I X
  obtain ⟨τ, ht, hw⟩ := h
  constructor
  intro D ho hd
  apply dense_iff_inter_open.mpr
  intro W hW hne
  obtain ⟨r, hr, hsub⟩ := rectangle hW hne
  let Moves := I → {S : Set X // Good S}
  let reply (n : ℕ) (p : Fin (n + 1) → Moves) (i : I) :=
    τ n (fun j ↦ (p j i).val)
  have next (n : ℕ) (p : Fin (n + 1) → Moves) :
      ∃ q : Moves, (∀ i, (q i).val ⊆ reply n p i) ∧ box (fun i ↦ (q i).val) ⊆ D n := by
    have hg (i : I) : Good (reply n p i) := by
      obtain ⟨h₁, h₂, -⟩ := ht n (fun j ↦ (p j i).val) (fun j ↦ (p j i).property)
      exact ⟨h₁, h₂⟩
    obtain ⟨h₁, h₂⟩ := good_box _ hg
    obtain ⟨q, hq, hsq⟩ := rectangle (h₁.inter (ho n))
      (dense_iff_inter_open.mp (hd n) _ h₁ h₂)
    refine ⟨fun i ↦ ⟨q i, hq i⟩, ?_, hsq.trans inter_subset_right⟩
    intro i x hx
    classical
    let y := update (fun j ↦ (hq j).2.choose) i x
    have hy : y ∈ box q := by
      intro j _
      by_cases e : j = i
      · subst j
        simpa [y] using hx
      · simpa [y, e] using (hq j).2.choose_spec
    simpa [y] using (hsq hy).1 i trivial
  choose move hm hd' using next
  let step : (n : ℕ) → (Fin n → Moves) → Moves
    | 0, _ => fun i ↦ ⟨r i, hr i⟩
    | n + 1, p => move n p
  let play (n : ℕ) := Nat.strongRecOn n (motive := fun _ ↦ Moves)
    (fun n prev ↦ step n fun i ↦ prev i.val i.isLt)
  have run (n : ℕ) : play n = step n (fun i ↦ play i.val) := by
    unfold play
    rw [Nat.strongRecOn_eq]
  have win (i : I) : (⋂ n : ℕ, (play n i).val).Nonempty := by
    have legal (n : ℕ) : (play (n + 1) i).val ⊆
        τ n (fun j ↦ (play j.val i).val) := by
      rw [run (n + 1)]
      exact hm n _ i
    obtain ⟨x, hx⟩ := hw (fun n ↦ (play n i).val) (fun n ↦ (play n i).property) legal
    exact ⟨x, mem_iInter.mpr fun n ↦ (ht n (fun j ↦ (play j.val i).val)
      (fun j ↦ (play j.val i).property)).2.2 (mem_iInter.mp hx n)⟩
  choose x hx using win
  refine ⟨x, hsub ?_, mem_iInter.mpr fun n ↦ hd' n (fun j ↦ play j.val) ?_⟩
  · intro i _
    have h₀ := mem_iInter.mp (hx i) 0
    rw [run 0] at h₀
    exact h₀
  · intro i _
    have hs := mem_iInter.mp (hx i) (n + 1)
    rw [run (n + 1)] at hs
    exact hs

/-- An indexed π-base. -/
private def Base (U : L → Set X) : Prop :=
  (∀ i, Good (U i)) ∧ ∀ W, Good W → ∃ i, U i ⊆ W

private def patterns (U : L → Set X) : Set (Set L) :=
  range fun x ↦ {i | x ∈ U i}

private theorem refine_box {U : L → Set X} (h : Base U) {W : Set (I → X)}
    (ho : @IsOpen _ (boxPowerTopology I X) W) (hn : W.Nonempty) :
    ∃ a : I → L, box (U ∘ a) ⊆ W := by
  obtain ⟨r, hr, hs⟩ := rectangle ho hn
  choose a ha using fun i ↦ h.2 _ (hr i)
  exact ⟨a, fun _ hx ↦ hs fun i hi ↦ ha i (hx i hi)⟩

/-- Only the point patterns of a π-base matter, and one can decrease the index set. -/
private theorem transfer [Nonempty L] {U : L → Set X} {V : L → Set Y}
    (hu : Base U) (hv : Base V) (he : patterns U = patterns V) (e : J ↪ I)
    (h : @BaireSpace _ (boxPowerTopology I X)) :
    @BaireSpace _ (boxPowerTopology J Y) := by
  classical
  let _ := boxPowerTopology I X
  let _ := boxPowerTopology J Y
  have pick (x : X) : ∃ y : Y, ∀ i, y ∈ V i ↔ x ∈ U i := by
    have hm : {i | x ∈ U i} ∈ patterns V := he ▸ mem_range_self x
    obtain ⟨y, hy⟩ := hm
    exact ⟨y, fun i ↦ Set.ext_iff.mp hy i⟩
  choose f hf using pick
  let F (x : I → X) (j : J) := f (x (e j))
  have lift (b : J → L) (a : I → L) {x : I → X}
      (hx : x ∈ box (U ∘ Function.extend e b a)) : F x ∈ box (V ∘ b) := by
    intro j _
    apply (hf _ _).mpr
    simpa only [comp_apply, e.injective.extend_apply] using hx (e j) trivial
  have gx (a : I → L) : Good (box (U ∘ a)) := good_box _ fun i ↦ hu.1 (a i)
  have gy (b : J → L) : Good (box (V ∘ b)) := good_box _ fun i ↦ hv.1 (b i)
  constructor
  intro D ho hd
  have dense (n : ℕ) : Dense (interior (F ⁻¹' D n)) := by
    apply dense_iff_inter_open.mpr
    intro W hW hne
    obtain ⟨a, ha⟩ := refine_box hu hW hne
    obtain ⟨hop, hnn⟩ := gy (a ∘ e)
    obtain ⟨b, hb⟩ := refine_box hv (hop.inter (ho n))
      (dense_iff_inter_open.mp (hd n) _ hop hnn)
    obtain ⟨hop', x, hx⟩ := gx (Function.extend e b a)
    refine ⟨x, ha ?_, interior_maximal (fun _ hz ↦ (hb (lift b a hz)).2) hop' hx⟩
    intro i hi
    by_cases he' : ∃ j, e j = i
    · obtain ⟨j, rfl⟩ := he'
      exact (hf _ _).mp ((hb (lift b a hx)).1 j trivial)
    · simpa only [comp_apply, Function.extend_apply' _ _ _ he'] using hx i hi
  have hD := h.baire_property _ (fun _ ↦ isOpen_interior) dense
  apply dense_iff_inter_open.mpr
  intro W hW hne
  obtain ⟨b, hb⟩ := refine_box hv hW hne
  let a : I → L := fun _ ↦ Classical.arbitrary L
  obtain ⟨hop, hnn⟩ := gx (Function.extend e b a)
  obtain ⟨x, hx, hx'⟩ := dense_iff_inter_open.mp hD _ hop hnn
  exact ⟨F x, hb (lift b a hx), mem_iInter.mpr fun n ↦
    (show x ∈ F ⁻¹' D n from interior_subset (mem_iInter.mp hx' n))⟩

private def Bad (S : Set (Set L)) (I : Type) : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (V : L → Set Y),
    Base V ∧ patterns V = S ∧ ¬ @BaireSpace _ (boxPowerTopology I Y)

private theorem choose_exponent (L : Type) :
    ∃ K : Set (Set L) → Type, ∀ S, (∃ I, Bad S I) → Bad S (K S) := by
  classical
  have pick (S : Set (Set L)) : ∃ I, (∃ J, Bad S J) → Bad S I := by
    by_cases h : ∃ J, Bad S J
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    · exact ⟨Unit, fun he ↦ (h he).elim⟩
  exact Classical.axiomOfChoice pick

private theorem baire_iff :
    @IsBaireSpace _ (boxPowerTopology I X) ↔ @BaireSpace _ (boxPowerTopology I X) :=
  let _ := boxPowerTopology I X
  ⟨fun h ↦ ⟨fun D ho hd ↦ h D fun i ↦ ⟨ho i, hd i⟩⟩,
    fun h D hd ↦ h.baire_property D (fun i ↦ (hd i).1) (fun i ↦ (hd i).2)⟩

/-- The pointwise and uniform formulations of Galvin's conjecture are equivalent. -/
public theorem op0528_iff_op0142 :
    EncyclopediaAndHandbook.GalvinConjectureBanachMazurBoxPowers ↔
    GalvinBanachMazurBoxPowerBaireConjecture := by
  constructor
  · intro h μ hμ
    have hi : Infinite μ.out := aleph0_le_mk_iff.mp (by rwa [mk_out])
    obtain ⟨K, hk⟩ := choose_exponent μ.out
    refine ⟨Σ S, K S, fun X _ hx ↦ ?_⟩
    rw [baire_iff]
    refine ⟨fun hw ↦ box_baire hw _, fun hb ↦ strategy_iff.mpr (h X ?_)⟩
    intro I
    obtain ⟨P, hp, hr, hcard⟩ := pi_family X
    obtain ⟨e⟩ : Nonempty (μ.out ≃ P) :=
      Cardinal.eq.mp (by rw [mk_out, hcard, hx])
    let U (i : μ.out) := (e i).val
    have hu : Base U := by
      refine ⟨fun i ↦ hp _ (e i).property, ?_⟩
      intro W hW
      obtain ⟨V, hv, hs⟩ := hr _ hW
      obtain ⟨i, hi⟩ := e.surjective ⟨V, hv⟩
      exact ⟨i, by simpa only [U, hi] using hs⟩
    by_contra hbad
    have bad : Bad (patterns U) I := ⟨X, inferInstance, U, hu, rfl, hbad⟩
    obtain ⟨Y, tY, V, hv, he, hno⟩ := hk (patterns U) ⟨I, bad⟩
    let emb : K (patterns U) ↪ Σ S, K S := ⟨Sigma.mk _, by
      intro i j hij
      simpa using hij⟩
    exact hno (transfer hu hv he.symm emb hb)
  · intro h X _ hx
    apply strategy_iff.mp
    rcases lt_or_ge (topPiWeight X) ℵ₀ with hfin | hinf
    · exact win_finite hfin
    obtain ⟨I, hi⟩ := h _ hinf
    exact (hi X rfl).mpr (baire_iff.mpr (hx I))

end TopologyByExample.OpenProblems.Resolved.GalvinBoxPowers
