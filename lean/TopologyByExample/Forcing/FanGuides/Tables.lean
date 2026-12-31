/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Keep
public import TopologyByExample.Forcing.TestSystems.Quotient
import TopologyByExample.Forcing.TestSystems.Names
import all TopologyByExample.Forcing.FanGuides.Fan
import all TopologyByExample.Forcing.FanGuides.FanStep
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Names of functions on finite sequences

Let `P` be a projection of a poset `Q`. A table for `P` of a function on the finite sequences in
`A` interprets a table for `Q` below a condition of `Q`, if for each finite sequence `t` the values
at the initial segments of `t` are also decided by conditions of `Q` with projection in the generic
set. We describe interpretations in terms of generic sets, and prove that a generic set which meets
the dense sets of a submodel, and whose names have values covered by the guide, gives a guide for
the extension of the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit PartitionTight
open RandomGuess (Table Proj Has)
open PartitionPromise (Widths Guide)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {b v : ℕ → ZFSet.{u}}
  {A B C D E I K N W X Z c e i j k p q r r' s s' t u w x y θ : ZFSet.{u}}

/-! ### Initial segments -/

/-- A finite sequence has finitely many initial segments. -/
theorem finite_segments (ht : t ∈ finSeqs A) : {s | s ∈ finSeqs A ∧ s ⊆ t}.Finite := by
  obtain ⟨n, hn⟩ := mem_omega_iff.mp (PartitionPromise.dom_seq ht)
  refine ((Set.finite_le_nat n).image fun m : ℕ ↦ restrict t (zfNat m)).subset fun s h ↦ ?_
  obtain ⟨hs, hst⟩ := h
  obtain ⟨m, hm⟩ := mem_omega_iff.mp (PartitionPromise.dom_seq hs)
  have h1 := finSeqs_subset_dom_of_subset hst
  rw [hm, hn] at h1
  obtain ⟨-, h2, h3, h4⟩ := PartitionPromise.restrict_seq ht (hn ▸ h1) (zfNat_mem_omega m)
  refine ⟨m, zfNat_subset_iff.mp h1, ?_⟩
  refine ZFSet.ext fun x ↦ ⟨fun hx ↦ PartitionPromise.seq_eq (PartitionPromise.seq_isFunction ht)
    h2 hst (by rw [h3, hm]) hx, fun hx ↦ h4 s hst (by rw [hm]) hx⟩

/-- An initial segment of a member of the path is a member of the path. -/
theorem eq_path (g : Guide V N A W b v) (ht : t ∈ finSeqs A) {n : ℕ} (h : t ⊆ b n) :
    ∃ l ≤ n, t = b l := PartitionPromise.Guide.eq_path g ht h

/-! ### Tables -/

/-- The set of pairs `(t, X)` such that `X` has the width `j` at `t`. -/
noncomputable def slice (A B W j : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ZFSet.pair j x ∈ W) (ZFSet.prod (finSeqs A) B)

/-- The set `D` is a table for `P` of a function whose values have the width `j`. -/
abbrev Tab (A B W : ZFSet.{u}) (P : ForcingPoset V) (j D : ZFSet.{u}) : Prop :=
  Table P (finSeqs A) B (slice A B W j) D

theorem mem_slice (hW : Widths V A B K W) :
    ZFSet.pair t X ∈ slice A B W j ↔ ZFSet.pair j (ZFSet.pair t X) ∈ W := by
  refine ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨?_, h⟩⟩
  obtain ⟨_, -, t', ht, X', hX, he⟩ := hW.sub _ h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2
  exact ZFSet.pair_mem_prod.mpr ⟨ht, hX⟩

theorem slice_mem (hW : Widths V A B K W) (hj : j ∈ V) : slice A B W j ∈ V := by
  have h1 := finSeqs_mem_of_mem hW.base
  have h2 := hW.values
  have h3 := hW.mem
  exact sep_mem_of_definable (by zfdef) (prod_mem h1 h2)

/-- Widths grow. -/
theorem width_le (hW : Widths V A B K W) {m n : ℕ} (h : m ≤ n)
    (hx : ZFSet.pair (zfNat m) (ZFSet.pair t X) ∈ W) :
    ZFSet.pair (zfNat n) (ZFSet.pair t X) ∈ W := by
  induction h with
  | refl => exact hx
  | step _ ih => exact hW.mono ih

/-- A table for a width is a table for each larger width. -/
theorem Tab.raise {P : ForcingPoset V} (hW : Widths V A B K W) {m n : ℕ} (h : m ≤ n)
    (hD : Tab A B W P (zfNat m) D) : Tab A B W P (zfNat n) D :=
  ⟨hD.sub, hD.down, hD.unique, fun h1 ↦ (mem_slice hW).mpr (width_le hW h
    ((mem_slice hW).mp (hD.small h1))), hD.dense⟩

/-- Tables are names in the sense of the one-step theorems. -/
theorem Tab.nameOver {P : ForcingPoset V} (h : Tab A B W P j D) :
    PartitionPromise.NameOver P A W j D where
  sub w hw := by
    obtain ⟨r, hr, y, hy, rfl⟩ := ZFSet.mem_prod.mp (h.sub hw)
    obtain ⟨t, ht, X, -, rfl⟩ := ZFSet.mem_prod.mp hy
    exact ⟨r, hr, t, ht, X, rfl⟩
  width hx := (ZFSet.mem_sep.mp (h.small hx)).2
  dense r hr t ht := by
    obtain ⟨r', X, h1, h2⟩ := h.dense r hr t ht
    exact ⟨r', h1.mem_left, h1, X, h2⟩
  down hx _ hle := h.down hle hx
  unique := h.unique

/-- The conditions `s` and `r` decide the same values of the two tables at the initial segments
of `u`. -/
def Agree (A B E D s r u : ZFSet.{u}) : Prop := ∀ t ∈ finSeqs A, t ⊆ u → ∃ X ∈ B,
  ZFSet.pair s (ZFSet.pair t X) ∈ E ∧ ZFSet.pair r (ZFSet.pair t X) ∈ D

/-- Below `s` the table `E` for `P` interprets the table `D` for `Q` below the condition `r`. -/
def Reads (A B : ZFSet.{u}) (P Q : ForcingPoset V) (k E D s r : ZFSet.{u}) : Prop :=
  ∀ u ∈ finSeqs A, ∀ s' ∈ P.P, P.Le s' s → ∃ r' ∈ Q.P, Q.Le r' r ∧ P.Le (restrict r' k) s' ∧
    Agree A B E D (restrict r' k) r' u

theorem Reads.mono {P Q : ForcingPoset V} (h : Reads A B P Q k E D s r) (hs : P.Le s' s) :
    Reads A B P Q k E D s' r := fun u hu t ht hle ↦ h u hu t ht (hle.trans hs)

/-! ### Generic sets -/

section Generic

variable {P Q : ForcingPoset V} {G : Set ZFSet.{u}} {j' : ZFSet.{u}}

/-- Finitely many facts given by members of a generic set are given by one member. -/
theorem exists_common_mem (hG : IsGeneric P G) {S : Set ZFSet.{u}} (hS : S.Finite)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : ∀ w w' x, P.Le w' w → R w x → R w' x)
    (h : ∀ x ∈ S, ∃ w ∈ G, R w x) (hs : s ∈ G) : ∃ w ∈ G, P.Le w s ∧ ∀ x ∈ S, R w x := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact ⟨s, hs, P.le_refl s (hG.subset hs), fun _ h ↦ h.elim⟩
  | insert _ _ ih =>
    obtain ⟨w, hw, h1, h2⟩ := ih fun x hx ↦ h x (.inr hx)
    obtain ⟨w', hw', h3⟩ := h _ (.inl rfl)
    obtain ⟨w₀, h4, h5, h6⟩ := hG.directed hw hw'
    refine ⟨w₀, h4, h5.trans h1, fun x hx ↦ ?_⟩
    rcases hx with rfl | hx
    · exact hR _ _ _ h6 h3
    · exact hR _ _ _ h5 (h2 x hx)

/-- A generic set gives each value of a table. -/
theorem exists_val (hG : IsGeneric P G) (hD : Table P I C W D) (hI : I ∈ V) (hC : C ∈ V)
    (hDV : D ∈ V) (hx : x ∈ I) : ∃ X, ∃ w ∈ G, ZFSet.pair w (ZFSet.pair x X) ∈ D := by
  have hxV := trans hI hx
  obtain ⟨w, hw, ⟨a, -, ha⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun w ↦ ∃ a ∈ C, ZFSet.pair w (ZFSet.pair x a) ∈ D) (by zfdef) fun v hv _ ↦ by
      obtain ⟨u, a, h1, h2⟩ := hD.dense v hv x hx
      exact ⟨u, h1.mem_left, h1, a, (hD.mem h2).2.2, h2⟩
  exact ⟨a, w, hw, ha⟩

/-- Values given by a generic set are unique. -/
theorem val_unique (hG : IsGeneric P G) (hD : Table P I C W D) {X X' w w' : ZFSet.{u}}
    (hw : w ∈ G) (h : ZFSet.pair w (ZFSet.pair x X) ∈ D) (hw' : w' ∈ G)
    (h' : ZFSet.pair w' (ZFSet.pair x X') ∈ D) : X = X' := by
  obtain ⟨v, -, h1, h2⟩ := hG.directed hw hw'
  exact hD.unique (hD.down h1 h) (hD.down h2 h')

/-- The condition `r` decides the values of `D` at the initial segments of `u` as those given by the
table `E` and the generic set. -/
def Follows (A B E D : ZFSet.{u}) (G : Set ZFSet.{u}) (r u : ZFSet.{u}) : Prop :=
  ∀ t ∈ finSeqs A, t ⊆ u → ∃ X ∈ B, (∃ w ∈ G, ZFSet.pair w (ZFSet.pair t X) ∈ E) ∧
    ZFSet.pair r (ZFSet.pair t X) ∈ D

/-- Interpretations in terms of the generic set. -/
theorem Reads.follows (hS : finSeqs A ∈ V) (hB : B ∈ V) (hE : E ∈ V) (hD : D ∈ V) (hk : k ∈ V)
    (h : Reads A B P Q k E D s r) (hr : r ∈ Q.P) (hG : IsGeneric P G) (hs : s ∈ G)
    (hu : u ∈ finSeqs A) : ∃ r' ∈ Q.P, Q.Le r' r ∧ restrict r' k ∈ G ∧ Follows A B E D G r' u := by
  have hQ := Q.P_mem
  have hle := definable_le Q
  have huV := trans hS hu
  have hrV := trans hQ hr
  obtain ⟨w, hw, ⟨r', hr', h1, rfl, h2⟩, -⟩ := hG.meets_definable_denseBelow hs
    (Q := fun w ↦ ∃ r' ∈ Q.P, Q.Le r' r ∧ w = restrict r' k ∧ Agree A B E D w r' u)
    (by unfold Agree; zfdef [hle]) fun v hv hvs ↦ by
      obtain ⟨r', h1, h2, h3, h4⟩ := h u hu v hv hvs
      exact ⟨_, h3.mem_left, h3, r', h1, h2, rfl, h4⟩
  refine ⟨r', hr', h1, hw, fun t ht htu ↦ ?_⟩
  obtain ⟨X, hX, h3, h4⟩ := h2 t ht htu
  exact ⟨X, hX, ⟨_, hw, h3⟩, h4⟩

/-- If the generic set shows that `E` interprets `D` below `r`, then one of its members forces
this. -/
theorem exists_reads (hpr : Proj P Q k) (hS : finSeqs A ∈ V) (hB : B ∈ V) (hEV : E ∈ V)
    (hDV : D ∈ V) (hk : k ∈ V) (hE : Tab A B W P j E) (hD : Tab A B W Q j' D) (hr : r ∈ Q.P)
    (hG : IsGeneric P G) (h : ∀ u ∈ finSeqs A, ∃ r' ∈ Q.P, Q.Le r' r ∧ restrict r' k ∈ G ∧
      Follows A B E D G r' u) : ∃ w ∈ G, Reads A B P Q k E D w r := by
  have hQ := Q.P_mem
  have hP := P.P_mem
  have hle := definable_le Q
  have hle' := definable_le P
  have hrV := trans hQ hr
  obtain ⟨w, hw, h1 | ⟨u, hu, h1⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun w ↦ Reads A B P Q k E D w r ∨ ∃ u ∈ finSeqs A, ∀ r' ∈ Q.P, Q.Le r' r →
      P.Le (restrict r' k) w → ¬ Agree A B E D (restrict r' k) r' u)
    (by unfold Reads Agree; zfdef [hle, hle']) fun v hv _ ↦ by
      by_cases h : Reads A B P Q k E D v r
      · exact ⟨v, hv, P.le_refl v hv, .inl h⟩
      · unfold Reads at h
        push Not at h
        obtain ⟨u, hu, s', hs', h1, h2⟩ := h
        exact ⟨s', hs', h1, .inr ⟨u, hu, h2⟩⟩
  · exact ⟨w, hw, h1⟩
  · obtain ⟨r', hr', h2, h3, h4⟩ := h u hu
    obtain ⟨w₁, hw₁, h5, h6⟩ := hG.directed hw h3
    obtain ⟨w₂, hw₂, h7, h8⟩ := exists_common_mem hG (finite_segments hu)
      (R := fun w t ↦ ∃ X ∈ B, ZFSet.pair w (ZFSet.pair t X) ∈ E ∧
        ZFSet.pair r' (ZFSet.pair t X) ∈ D)
      (fun w w' t hw ⟨X, hX, h1, h2⟩ ↦ ⟨X, hX, hE.down hw h1, h2⟩) (fun t ⟨ht, htu⟩ ↦ by
        obtain ⟨X, hX, ⟨w, hw, h9⟩, h10⟩ := h4 t ht htu
        exact ⟨w, hw, X, hX, h9, h10⟩) hw₁
    obtain ⟨r₂, h9, rfl⟩ := hpr.glue hr' (h7.trans h6)
    refine (h1 r₂ h9.mem_left (h9.trans h2) (h7.trans h5) fun t ht htu ↦ ?_).elim
    obtain ⟨X, hX, h10, h11⟩ := h8 t ⟨ht, htu⟩
    exact ⟨X, hX, h10, hD.down h9 h11⟩

end Generic

/-! ### The generic set works for a submodel -/

/-- The generic set `G` works for the submodel `N` and the guide `b`, `v`: the pair of `G` and the
path is generic over `N`, and `v` almost contains the sequences read from the path by the tables in
`N`. -/
structure Works (P : ForcingPoset V) (A B W N : ZFSet.{u}) (b v : ℕ → ZFSet.{u})
    (G : Set ZFSet.{u}) : Prop where
  meets : ∀ D ∈ N, (∀ r ∈ P.P, ∀ t ∈ finSeqs A, ∃ r' ∈ P.P, ∃ e ∈ finSeqs A, P.Le r' r ∧ t ⊆ e ∧
    ZFSet.pair r' e ∈ D) → ∃ n, ∃ r ∈ G, r ∈ N ∧ ZFSet.pair r (b n) ∈ D
  covers : ∀ Z ∈ N, ∀ j ∈ ZFSet.omega.{u}, Tab A B W P j Z → ∃ m, ∀ n ≥ m, ∀ w ∈ G, ∀ X,
    ZFSet.pair w (ZFSet.pair (b n) X) ∈ Z → X ⊆ v n

/-- The parameters belong to the submodel. -/
structure InN (N A B K W : ZFSet.{u}) : Prop where
  base : A ∈ N
  seqs : finSeqs A ∈ N
  values : B ∈ N
  marks : K ∈ N
  widths : W ∈ N

section Submodel

variable {P Q : ForcingPoset V}

theorem nat_in (hm : Model V θ N) (hx : x ∈ N) (n : ℕ) : zfNat.{u} n ∈ N :=
  elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hx⟩ (zfNat_mem_omega n)

theorem slice_in (hm : Model V θ N) (h : InN N A B K W) (hj : j ∈ N) : slice A B W j ∈ N := by
  obtain ⟨-, h1, h2, h3, h4⟩ := h
  have hne : ∃ a, a ∈ N := ⟨_, h1⟩
  exact sep_mem_model hm (Model.prod_mem hm h1 h2) (by bdef hne)

/-- Being an interpretation, by a bounded formula. -/
def ReadsB (S B PP Pl QP Ql R E D s r : ZFSet.{u}) : Prop :=
  ∀ u ∈ S, ∀ s' ∈ PP, ZFSet.pair s' s ∈ Pl → ∃ r' ∈ QP, ZFSet.pair r' r ∈ Ql ∧
    ∃ w ∈ PP, ZFSet.pair r' w ∈ R ∧ ZFSet.pair w s' ∈ Pl ∧ ∀ t ∈ S, (∀ x ∈ t, x ∈ u) →
      ∃ X ∈ B, ZFSet.pair w (ZFSet.pair t X) ∈ E ∧ ZFSet.pair r' (ZFSet.pair t X) ∈ D

theorem readsB_iff (h : Proj P Q k) : ReadsB (finSeqs A) B P.P P.le Q.P Q.le
    (RandomGuess.resSet P Q k) E D s r ↔ Reads A B P Q k E D s r := by
  refine forall₂_congr fun u hu ↦ forall₂_congr fun s' _ ↦ imp_congr_right fun _ ↦
    exists_congr fun r' ↦ and_congr_right fun hr' ↦ and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨w, -, h1, h2, h3⟩
    obtain rfl := ((RandomGuess.mem_resSet h).mp h1).2
    exact ⟨h2, fun t ht htu ↦ h3 t ht fun x hx ↦ htu hx⟩
  · rintro ⟨h2, h3⟩
    exact ⟨_, h.res hr', (RandomGuess.mem_resSet h).mpr ⟨hr', rfl⟩, h2,
      fun t ht htu ↦ h3 t ht fun x hx ↦ htu x hx⟩

/-- A generic set which works is given by a generic condition. -/
theorem Works.meets_dense {G : Set ZFSet.{u}} (h : Works P A B W N b v G) (hm : Model V θ N)
    (hPN : Has N P) (hS : finSeqs A ∈ N) {X : ZFSet.{u}} (hX : X ∈ N)
    (hd : ∀ r ∈ P.P, ∃ d ∈ X, P.Le d r) : ∃ p ∈ N, p ∈ G ∧ ∃ d ∈ X, P.Le p d := by
  have hP := hPN.carrier
  have hl := hPN.order
  have hne : ∃ a, a ∈ N := ⟨_, hS⟩
  obtain ⟨n, r, hr, hrN, hd⟩ := h.meets (ZFSet.sep (fun z ↦ ∃ r ∈ P.P, ∃ t ∈ finSeqs A,
    z = ZFSet.pair r t ∧ ∃ d ∈ X, ZFSet.pair r d ∈ P.le) (ZFSet.prod P.P (finSeqs A)))
    (sep_mem_model hm (Model.prod_mem hm hP hS) (by bdef hne)) fun r hr t ht ↦ by
      obtain ⟨d, hd, hdr⟩ := hd r hr
      exact ⟨d, hdr.mem_left, t, ht, hdr, fun _ h ↦ h, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hdr.mem_left, ht⟩, d, hdr.mem_left, t, ht, rfl, d, hd,
          P.le_refl d hdr.mem_left⟩⟩
  obtain ⟨-, r', -, t, -, he, d, hd, hrd⟩ := ZFSet.mem_sep.mp hd
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
  exact ⟨r, hrN, hr, d, hd, hrd⟩

end Submodel

/-- **Generic sets which work give guides** for the extension of the submodel. -/
theorem guide_of_works {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hW : Widths M.carrier A B K W) (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ) (hPN : Has N P)
    (ho : P.one ∈ N) (hIn : InN N A B K W) (g : Guide M.carrier N A W b v) (hG : IsGeneric P G)
    (hm' : Model (M.extend P hG).carrier θ (genericSubmodel P N G))
    (h : Works P A B W N b v G) :
    Guide (M.extend P hG).carrier (genericSubmodel P N G) A W b v := by
  have hS := hIn.seqs
  have hB := hIn.values
  have up {x : ZFSet.{u}} (hx : x ∈ N) := RandomGuess.sub_extend hm ho hG.one_mem hG hx
  have hsub {x : ZFSet.{u}} (hx : x ∈ M.carrier) : x ∈ (M.extend P hG).carrier :=
    subset_genericExtension _ hG.one_mem hx
  have hP := hPN.carrier
  have hl := hPN.order
  have hne : ∃ a, a ∈ N := ⟨_, hS⟩
  have hSM := hm.trans hS
  refine ⟨g.seq, fun n ↦ up (g.inN n), g.length, g.mono, ?_, ?_, fun D hD hDs hDd ↦ ?_,
    fun Φ hΦ j hj hf hw ↦ ?_⟩
  · obtain ⟨β, hβ, h⟩ := g.path
    exact ⟨β, hsub hβ, h⟩
  · obtain ⟨β, hβ, h⟩ := g.sets
    exact ⟨β, hsub hβ, h⟩
  · obtain ⟨τ, hτ, hn, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hD
    obtain ⟨E, hE, -, hEm⟩ := RandomGuess.exists_forced hm hpow hPN ho hS hτ
    have htr {x} (hx : x ∈ finSeqs A) : x ∈ val G τ ↔ ∃ p ∈ G, ZFSet.pair p x ∈ E := by
      have h := truth_mem hG (check_mem P.one_mem (trans hSM hx)) (hm.trans hτ)
        (isName_check P.one_mem_P x) hn
      rw [val_check hG.one_mem] at h
      rw [h]
      exact exists_congr fun p ↦ and_congr_right fun hp ↦
        ((hEm p x).trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hG.subset hp, hx, h⟩⟩).symm
    obtain ⟨n, r, hr, -, hrn⟩ := h.meets (ZFSet.sep (fun z ↦ ∃ r ∈ P.P, ∃ e ∈ finSeqs A,
      z = ZFSet.pair r e ∧ (z ∈ E ∨ ∀ r' ∈ P.P, ZFSet.pair r' r ∈ P.le → ∀ e' ∈ finSeqs A,
        (∀ x ∈ e, x ∈ e') → ZFSet.pair r' e' ∉ E)) (ZFSet.prod P.P (finSeqs A)))
      (sep_mem_model hm (Model.prod_mem hm hP hS) (by bdef hne)) fun r hr t ht ↦ by
        by_cases hc : ∃ r' ∈ P.P, P.Le r' r ∧ ∃ e' ∈ finSeqs A, t ⊆ e' ∧ ZFSet.pair r' e' ∈ E
        · obtain ⟨r', hr', h1, e, he, h2, h3⟩ := hc
          exact ⟨r', hr', e, he, h1, h2, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr', he⟩,
            r', hr', e, he, rfl, .inl h3⟩⟩
        · exact ⟨r, hr, t, ht, P.le_refl r hr, fun _ h ↦ h, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hr, ht⟩, r, hr, t, ht, rfl, .inr fun r' hr' h1 e' he' h2 h3 ↦
              hc ⟨r', hr', h1, e', he', fun x hx ↦ h2 x hx, h3⟩⟩⟩
    obtain ⟨-, r', hr', e, he, heq, h1⟩ := ZFSet.mem_sep.mp hrn
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    refine ⟨n, ?_⟩
    rcases h1 with h1 | h1
    · exact (htr he).mpr ⟨r, hr, h1⟩
    · obtain ⟨e', he', hee⟩ := hDd _ he
      obtain ⟨p, hp, h2⟩ := (htr (hDs he')).mp he'
      obtain ⟨p', hp', h3, h4⟩ := hG.directed hr hp
      obtain ⟨-, h5, h6⟩ := (hEm _ _).mp h2
      exact (h1 p' (hG.subset hp') h3 e' (hDs he') (fun x hx ↦ hee hx)
        ((hEm _ _).mpr ⟨hG.subset hp', h5, h6.mono h4⟩)).elim
  · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    have hS' := up hS
    have hB' := up hB
    have hne' : ∃ a, a ∈ genericSubmodel P N G := ⟨_, hS'⟩
    let f := ZFSet.sep (fun z ↦ z ∈ Φ) (ZFSet.prod (finSeqs A) B)
    have hf' : f ∈ genericSubmodel P N G :=
      sep_mem_model hm' (Model.prod_mem hm' hS' hB') (by bdef hne')
    have hfm {t X} (h : ZFSet.pair t X ∈ f) : ZFSet.pair t X ∈ Φ := (ZFSet.mem_sep.mp h).2
    have hv {t} (ht : t ∈ finSeqs A) : ∃ X ∈ B, ZFSet.pair t X ∈ f ∧
        ZFSet.pair (zfNat j) (ZFSet.pair t X) ∈ W := by
      obtain ⟨X, h1, h2⟩ := hw t ht
      have h3 := ZFSet.mem_sep.mp ((mem_slice hW).mpr h2)
      exact ⟨X, (ZFSet.pair_mem_prod.mp h3.1).2, ZFSet.mem_sep.mpr ⟨h3.1, h1⟩, h2⟩
    have hff : ZFSet.IsFunc (finSeqs A) B f := ⟨ZFSet.sep_subset, fun t ht ↦ by
      obtain ⟨X, -, h1, -⟩ := hv ht
      exact ⟨X, h1, fun X' h2 ↦ hf _ _ _ (hfm h2) (hfm h1)⟩⟩
    have hap {t X} (h : ZFSet.pair t X ∈ f) : apply f t = X :=
      apply_eq_of_mem (isFunction_of_isFunc hff) h
    obtain ⟨Z, hZ, hZt, hZv⟩ := RandomGuess.exists_table_of_name hm hpow hPN ho hG hS hB
      (slice_in hm hIn (nat_in hm hS j)) hf' hff fun t ht ↦ by
        obtain ⟨X, -, h1, h2⟩ := hv ht
        exact hap h1 ▸ (mem_slice hW).mpr h2
    obtain ⟨m, hm⟩ := h.covers Z hZ _ hj hZt
    refine ⟨m, fun n hn X hX ↦ ?_⟩
    obtain ⟨w, hw, h1⟩ := hZv _ (g.seq n)
    obtain ⟨X', -, h2, -⟩ := hv (g.seq n)
    obtain rfl := hf _ _ _ hX (hfm h2)
    exact hm n hn w hw X (hap h2 ▸ h1)

end TopologyByExample.Forcing.FanIteration
