/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Families
public import TopologyByExample.Forcing.MeasuredQSet.Sequence
public import TopologyByExample.Forcing.MeasuredQSet.Tests
import TopologyByExample.Forcing.CreatureQSet.Proper
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.CreatureQSet.Primitive
import all TopologyByExample.Forcing.Examples.PFADefs

/-!
# Steps of conditions which decide sequences of tests

Let `N` be a countable elementary submodel and let `K n` be tables in `N` of names of sequences of
tests. Every condition in `N` has, for almost all levels, steps from this level on which decide all
values of a given name, and by elementarity a sequence of such steps belongs to `N`. In terms of
sets of lists of numbers, these steps supply the next trees for the fusion of stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open TransitiveModel PartitionForcing PartitionForcing.Different PartitionTight Encodable
open ProperIteration CreatureQSet CreatureQSet.Params PointKept RandomKept
open RandomGuess hiding Table Le

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y H θ N S S' G : ZFSet.{u}} {l : ℕ → ℕ} {e m n ℓ : ℕ} {a K : ℕ → ZFSet.{u}}

/-- The set of codes of tests. -/
noncomputable def testCodes : ZFSet.{u} := natSet {n | ∃ t : Test, encode t = n}

/-- The set `G` is a table of names of a sequence of tests with the rate `e`. -/
def IsRow (P : ForcingPoset V) (e : ℕ) (G : ZFSet.{u}) : Prop :=
  RandomGuess.Table P ZFSet.omega testCodes (rate e) G

/-- The value at the place `m` of the name with the table `G` is decided at the level `e`. -/
def DecidesVal (S G : ZFSet.{u}) (m e : ℕ) : Prop := ∀ v ∈ S, lh v = e →
  ∃ x ∈ ZFSet.omega.{u}, ZFSet.pair (cone S v) (ZFSet.pair (zfNat m) x) ∈ G

/-- The members of a row are tests. -/
theorem IsRow.exists_test {P : ForcingPoset V} (h : IsRow P e G) {p x : ZFSet.{u}}
    (hx : ZFSet.pair p (ZFSet.pair (zfNat m) x) ∈ G) :
    ∃ t : Test, x = zfNat (encode t) ∧ Small e m t := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ (h.mem hx).2.2)
  obtain ⟨t, rfl⟩ := zfNat_mem_natSet.mp (h.mem hx).2.2
  exact ⟨t, rfl, mem_rate.mp (h.small hx)⟩

/-- The set of codes of tests belongs to every model. -/
theorem testCodes_mem : testCodes.{u} ∈ V := by
  have h𝒩 := arithClosed_reals (V := V)
  have : Ar (reals V) fun a : ℕ ↦ ∃ t : Test, encode t = a := by arith h𝒩
  unfold Ar at this
  have : {a : ℕ | ∃ t : Test, encode t = a} ∈ reals V := by simpa using this
  exact this

/-- Rows are tables below each condition. -/
theorem IsRow.table {P : ForcingPoset V} (h : IsRow P e G) (hG : G ∈ V) (p : ZFSet.{u}) :
    PartitionForcing.Table P p ZFSet.omega G where
  mem := hG
  set := omega_mem
  sub _ _ _ hs := ⟨(h.mem hs).1, (h.mem hs).2.1, natSet_subset _ (h.mem hs).2.2⟩
  down _ _ _ _ hs ht := h.down ht hs
  uniq _ _ _ _ h1 h2 := h.unique h1 h2
  dense n hn s hs := by
    obtain ⟨t, x, h1, h2⟩ := h.dense s hs.mem_left n hn
    exact ⟨t, h1, x, h2⟩

section Poset

variable {hMV : M ⊆ V} {hT : T ∈ V} {hY : Y ∈ V}

/-- Values which are decided at a node are decided at longer nodes of smaller conditions. -/
theorem Val.mono {G : ZFSet.{u}} (hG : IsRow (D.poset hMV hT hY) e G) (hv : D.Valid V)
    (hS : S ∈ D.conds V T Y) (hS' : S' ∈ D.conds V T Y) (hSS : S' ⊆ S) {u v : List ℕ} {b : ℕ}
    (h : Val G S u m b) (huv : u <+: v) (hvS : node v ∈ S') : Val G S' v m b := by
  have hSc := ((mem_conds_of_valid hMV hv).mp hS).2
  refine ⟨hvS, hG.down ((poset_le hMV hT hY).mpr ⟨cone_mem_conds hMV hv hS' hvS,
    cone_mem_conds hMV hv hS h.1, cone_sub_cone hSc.tree hSS (node_mem v) (node_mem u)
      (node_subset_iff.mpr huv)⟩) h.2⟩

/-- All nodes above the level decide a test. -/
theorem DecidesVal.exists_test {G : ZFSet.{u}} (h : DecidesVal S G m n)
    (hG : IsRow (D.poset hMV hT hY) e G) (hv : D.Valid V) (hS : S ∈ D.conds V T Y) {u : List ℕ}
    (hu : node u ∈ S) (hn : n ≤ u.length) : ∃ t : Test, Val G S u m (encode t) := by
  have hSc := ((mem_conds_of_valid hMV hv).mp hS).2
  have hsub : node.{u} (u.take n) ⊆ node u := node_subset_iff.mpr (List.take_prefix n u)
  have hw : node (u.take n) ∈ S := hSc.down _ hu _ (node_mem _) hsub
  obtain ⟨x, -, hx⟩ := h _ hw (by rw [lh_node, List.length_take_of_le hn])
  obtain ⟨t, rfl, -⟩ := hG.exists_test hx
  exact ⟨t, Val.mono hG hv hS hS (fun _ h ↦ h) ⟨hw, hx⟩ (List.take_prefix n u) hu⟩

/-- **Steps which decide a row extend stages.** -/
theorem extends_of_step (hG : IsRow (D.poset hMV hT hY) e G) (hv : D.Valid V)
    {A A' : List ℕ → Prop} {D' : List ℕ → ℕ → Test → Prop} {b : ZFSet.{u}}
    (hA' : tset A' ∈ D.conds V T Y) (hs : D.Step T Y (tset A) b n ℓ (tset A'))
    (hd : ∀ m, ∃ k, DecidesVal (tset A') G m k)
    (hD : ∀ u m t, D' u m t ↔ Val G (tset A') u m (encode t)) (σ : Stage) (hσ : σ.S = A) :
    Stage.Extends e σ A' D' ℓ := by
  subst hσ
  have hc := hs.cond
  have hsnoc (u : List ℕ) (d : ℕ) : snoc (node.{u} u) (zfNat d) = node (app u d) :=
    (node_concat u d).symm
  have hdown {u : List ℕ} {d : ℕ} (h : A' (app u d)) : A' u := node_mem_tset.mp
    (hc.down _ (node_mem_tset.mpr h) _ (node_mem u)
      (node_subset_iff.mpr (List.prefix_append u [d])))
  refine ⟨fun h ↦ node_mem_tset.mp (hs.sub (node_mem_tset.mpr h)), fun h hl ↦
    node_mem_tset.mp (hs.low _ (node_mem_tset.mpr h) (by rwa [lh_node])), hdown, fun {u} h ↦ ?_,
    fun {u m t d} h h1 ↦ ?_, fun {u m t t'} _ h1 h2 ↦ ?_, fun {u m t} _ h1 ↦ ?_, fun m ↦ ?_⟩
  · obtain ⟨d, hd⟩ := hc.next _ (node_mem_tset.mpr h)
    exact ⟨d, node_mem_tset.mp (hsnoc u d ▸ hd)⟩
  · rw [hD] at h1 ⊢
    exact h1.mono hG hv hA' hA' (fun _ h ↦ h) (List.prefix_append u [d]) (node_mem_tset.mpr h)
  · exact encode_injective (zfNat_injective (hG.unique ((hD _ _ _).mp h1).2 ((hD _ _ _).mp h2).2))
  · obtain ⟨t', h2, h3⟩ := hG.exists_test ((hD _ _ _).mp h1).2
    exact encode_injective (zfNat_injective h2) ▸ h3
  · obtain ⟨k, hk⟩ := hd m
    refine ⟨k, fun u hu hl ↦ ?_⟩
    obtain ⟨t, ht⟩ := hk.exists_test hG hv hA' (node_mem_tset.mpr hu) hl
    exact ⟨t, (hD _ _ _).mpr ht⟩

end Poset

/-! ### The formulas -/

/-- All values of the name with the table `G` are decided at some levels. -/
def DecNat (E : Env.{u}) (S G : ZFSet.{u}) : Prop := ∀ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
  ∀ v ∈ S, ZFSet.pair v k ∈ lengths.{u} → ∃ x ∈ ZFSet.omega.{u}, ∃ c ∈ E.C,
    Env.IsCone S v c ∧ ZFSet.pair c (ZFSet.pair m x) ∈ G

/-- The formula for decisions. -/
theorem decNat_iff (hMV : M ⊆ V) (hv : D.Valid V) (hS : S ∈ D.conds V T Y) :
    DecNat (env D V T Y H) S G ↔ ∀ m, ∃ k, DecidesVal S G m k := by
  have hs : S ⊆ Seqs := fun _ h ↦ full_sub (((mem_conds_of_valid hMV hv).mp hS).2.sub h)
  have key (m k : ℕ) : (∀ v ∈ S, ZFSet.pair v (zfNat k) ∈ lengths.{u} → ∃ x ∈ ZFSet.omega.{u},
      ∃ c ∈ (env D V T Y H).C, Env.IsCone S v c ∧ ZFSet.pair c (ZFSet.pair (zfNat m) x) ∈ G) ↔
        DecidesVal S G m k := by
    refine forall₂_congr fun v hvS ↦ ?_
    rw [mem_lengths (hs hvS), zfNat_injective.eq_iff, eq_comm]
    refine imp_congr_right fun _ ↦ exists_congr fun a ↦ and_congr_right fun _ ↦ ?_
    constructor
    · rintro ⟨c, -, hc, h⟩
      exact eq_cone_iff.mpr hc ▸ h
    · exact fun h ↦ ⟨_, cone_mem_conds hMV hv hS hvS, eq_cone_iff.mp rfl, h⟩
  constructor
  · intro h m
    obtain ⟨k, hk, h1⟩ := h _ (zfNat_mem_omega m)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k, (key m k).mp h1⟩
  · intro h m hm
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨k, hk⟩ := h m
    exact ⟨_, zfNat_mem_omega k, (key m k).mpr hk⟩

/-- The function `f` chooses, for each level from `l` on, a step which decides the name. -/
def Chooses (E : Env.{u}) (S b n l G f : ZFSet.{u}) : Prop := ∀ L ∈ ZFSet.omega.{u}, ∃ S' ∈ E.C,
  ZFSet.pair L S' ∈ f ∧ (∀ S'' ∈ E.C, ZFSet.pair L S'' ∈ f → S'' = S') ∧
    ((∀ y ∈ l, y ∈ L) → E.IsStep S b n L S' ∧ DecNat E S' G)

/-- The formula for choices of steps can be used in submodels. -/
theorem bdef_chooses {E : Env.{u}} {b k : ZFSet.{u}} {n : ZFSet.{u}} (h : E.In {x | x ∈ N})
    (hne : ∃ a, a ∈ N) (hS : S ∈ N) (hb : b ∈ N) (hn : n ∈ N) (hk : k ∈ N) (hG : G ∈ N) :
    BDef N fun ρ ↦ Chooses E S b n k G (ρ 0) := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16⟩ := h
  simp only [Set.mem_ofPred_eq] at *
  unfold Chooses Env.IsStep DecNat Env.IsCone Env.BigFrom Env.Snoc Env.Right
  bdef hne

/-- The relation between a level and a good step is definable. -/
theorem definable_chooses {E : Env.{u}} {b k : ZFSet.{u}} {n : ZFSet.{u}} (h : E.In V)
    (hS : S ∈ V) (hb : b ∈ V) (hn : n ∈ V) (hk : k ∈ V) (hG : G ∈ V) :
    Definable2 V fun L S' ↦ (∀ y ∈ k, y ∈ L) → E.IsStep S b n L S' ∧ DecNat E S' G := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16⟩ := h
  unfold Env.IsStep DecNat Env.IsCone Env.BigFrom Env.Snoc Env.Right
  zfdef

/-! ### The supply of steps -/

/-- The sets `a n` are finite sets of countable ordinals in `N`, and the sets `K n` are tables
in `N` of names of sequences of tests. -/
structure RowData (P : ForcingPoset V) (Ω N : ZFSet.{u}) (a K : ℕ → ZFSet.{u}) (e : ℕ → ℕ) :
    Prop where
  a_mem : ∀ n, a n ∈ N
  a_sub : ∀ n, a n ⊆ Ω
  a_fin : ∀ n, {z | z ∈ a n}.Finite
  K_mem : ∀ n, K n ∈ N
  row : ∀ n, IsRow P (e n) (K n)

/-- A good step from the tree `A` to the tree `A'`: the tree `A'` is a step from the level `ℓ` on
for the set `a n` of indices, and its nodes decide the tests of the name with the table `K n`, as
given by `D'`. -/
structure GoodStep (D : Params M) (V : Set ZFSet.{u}) [TransitiveModel V] (T Y : ZFSet.{u})
    (a K : ℕ → ZFSet.{u}) (n ℓ : ℕ) (A A' : List ℕ → Prop) (D' : List ℕ → ℕ → Test → Prop) :
    Prop where
  cond₀ : tset A ∈ D.conds V T Y
  cond : tset A' ∈ D.conds V T Y
  step : D.Step T Y (tset A) (a n) n ℓ (tset A')
  dec : ∀ m, ∃ k, DecidesVal (tset A') (K n) m k
  iff : ∀ u m t, D' u m t ↔ Val (K n) (tset A') u m (encode t)

/-- **Sequences of good steps in the submodel.** -/
theorem exists_steps (h : Setting D V T Y H θ N l) {b : ZFSet.{u}} (hS : S ∈ N)
    (hSc : S ∈ D.conds V T Y) (hb : b ∈ N) (hbs : b ⊆ aleph1In M) (hbf : {z | z ∈ b}.Finite)
    (hG : G ∈ N) (hGr : IsRow (D.poset h.sub h.T_mem h.Y_mem) e G) (n : ℕ) :
    ∃ (l₀ : ℕ) (f : ZFSet.{u}) (s : ℕ → ZFSet.{u}), Family N (D.conds V T Y) f s ∧
      ∀ L ≥ l₀, D.Step T Y S b n L (s L) ∧ ∀ m, ∃ k, DecidesVal (s L) G m k := by
  have hN := h.model
  have hne := hN.nonempty
  have hω := hN.omega
  have hVt {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ V := hN.model.trans hx
  obtain ⟨hSV, hSi⟩ := (mem_conds_of_valid h.sub h.valid).mp hSc
  have hC : D.conds V T Y ∈ N := h.env.C
  obtain ⟨l₀, hl⟩ := hSi.exists_step_levels h.valid h.sub h.T_mem h.Y_mem hSV
    (hGr.table (hVt hG) S) (hVt hb) hbs hbf n
  have hiff {L : ℕ} {S' : ZFSet.{u}} (hS' : S' ∈ D.conds V T Y) :
      ((env D V T Y H).IsStep S b (zfNat n) (zfNat L) S' ∧ DecNat (env D V T Y H) S' G) ↔
        D.Step T Y S b n L S' ∧ ∀ m, ∃ k, DecidesVal S' G m k := by
    obtain ⟨h1, h2⟩ := (mem_conds_of_valid h.sub h.valid).mp hS'
    exact and_congr (isStep_iff hSi h2 h1 hbs h.nats_mem) (decNat_iff h.sub h.valid hS')
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (hVt hω) (hVt hC)
    (definable_chooses h.env_mem hSV (hVt hb) (hVt (hN.nat n)) (hVt (hN.nat l₀)) (hVt hG))
    fun L hL ↦ by
      obtain ⟨L, rfl⟩ := mem_omega_iff.mp hL
      by_cases hLl : l₀ ≤ L
      · obtain ⟨q, hq, hqs, hqd⟩ := hl L hLl
        have hqC := (mem_conds_of_valid h.sub h.valid).mpr ⟨hq, hqs.cond⟩
        exact ⟨q, hqC, fun _ ↦ (hiff hqC).mpr ⟨hqs, hqd⟩⟩
      · exact ⟨S, hSc, fun h' ↦ (hLl (zfNat_subset_iff.mp fun _ h ↦ h' _ h)).elim⟩
  have hFF := isFunction_of_isFunc hFf
  obtain ⟨f, hf, hfs, hfc⟩ := exists_mem_model hN.model (prod_mem_submodel hN.model hω hC)
    (R := fun f ↦ (∀ q ∈ f, q ∈ ZFSet.prod ZFSet.omega (D.conds V T Y)) ∧
      Chooses (env D V T Y H) S b (zfNat n) (zfNat l₀) G f)
    (.and (by have := prod_mem_submodel hN.model hω hC; bdef hne)
      (bdef_chooses h.env hne hS hb (hN.nat n) (hN.nat l₀) hG)) hF hFf.1
    ⟨fun q hq ↦ hFf.1 hq, fun L hL ↦ ⟨_, apply_mem_codomain hFf hL,
      pair_apply_mem hFF ((dom_eq_of_isFunc hFf).symm ▸ hL),
      fun S'' _ h1 ↦ (apply_eq_of_mem hFF h1).symm, hFs L hL⟩⟩
  choose s hsC hsf hsu hs using fun L : ℕ ↦ hfc _ (zfNat_mem_omega L)
  refine ⟨l₀, f, s, ⟨hf, hC, hsC, fun L y ↦ ⟨fun hy ↦ hsu L y
    (ZFSet.pair_mem_prod.mp (hfs _ hy)).2 hy, fun hy ↦ hy ▸ hsf L⟩⟩, fun L hL ↦ ?_⟩
  exact (hiff (hsC L)).mp (hs L fun _ h ↦ zfNat_subset_iff.mpr hL h)

/-- **The supply of good steps.** -/
theorem supply (h : Setting D V T Y H θ N l) {e : ℕ → ℕ}
    (hd : RowData (D.poset h.sub h.T_mem h.Y_mem) (aleph1In M) N a K e) :
    Supply (reals N) (fun A ↦ tset A ∈ D.conds V T Y) (GoodStep D V T Y a K) where
  next n A hA hAr := by
    have hN := h.model
    have h𝒩 := hN.arithClosed
    have hC : D.conds V T Y ∈ N := h.env.C
    have hAN : tset A ∈ N := by
      obtain ⟨f, hf⟩ := exists_family hN (X := fun _ ↦ A)
        (hAr.comp h𝒩 (f := fun p : ℕ × List ℕ ↦ p.2) (by arith h𝒩)) hC fun _ ↦ hA
      have hfN := hf.mem
      have h0 := hN.nat 0
      obtain ⟨y, hy, h1⟩ := hN.model.pick (sep_mem_model hN.model hC (R := fun y ↦
        ZFSet.pair (zfNat 0) y ∈ f) (by have := hN.nonempty; bdef this))
          ⟨tset A, ZFSet.mem_sep.mpr ⟨hA, (hf.iff 0 _).mpr rfl⟩⟩
      exact (hf.iff 0 y).mp (ZFSet.mem_sep.mp h1).2 ▸ hy
    obtain ⟨l₀, f, s, hf, hs⟩ := exists_steps h hAN hA (hd.a_mem n) (hd.a_sub n) (hd.a_fin n)
      (hd.K_mem n) (hd.row n) n
    have hsc (L : ℕ) : D.IsCond T Y (s L) := ((mem_conds_of_valid h.sub h.valid).mp (hf.val L)).2
    have hts (L : ℕ) : tset (fun u ↦ node u ∈ s L) = s L :=
      tset_node fun _ h ↦ full_sub ((hsc L).sub h)
    have hPN : ZFSet.prod ZFSet.omega (D.conds V T Y) ∈ N :=
      prod_mem_submodel hN.model hN.omega hC
    obtain ⟨g, hg⟩ := family_const hN (B := insert (K n) ∅) (by
      exact elemSubmodel_insert_mem hN.model.mem hN.model.regular hN.model.omega
        hN.model.elem.2.2 (hd.K_mem n) h.env.empty) (hd.K_mem n) (ZFSet.mem_insert _ _)
    have h1 := (hf.ar_val hN hg hC fun i v hv ↦ cone_mem_conds h.sub h.valid (hf.val i) hv).comp
      h𝒩 (f := fun p : ℕ × List ℕ × ℕ × Test ↦ ((0, p.1), p.2.1, p.2.2.1, encode p.2.2.2))
        (by arith h𝒩 [Primrec.encode])
    refine ⟨l₀, e n, fun L u ↦ node u ∈ s L, fun L u m t ↦ Val (K n) (s L) u m (encode t),
      hf.ar_tree hN, h1, fun L hL ↦ ?_⟩
    obtain ⟨h2, h3⟩ := hs L hL
    have h4 : GoodStep D V T Y a K n L A (fun u ↦ node u ∈ s L)
        fun u m t ↦ Val (K n) (s L) u m (encode t) := by
      refine ⟨hA, ?_, ?_, ?_, fun u m t ↦ ?_⟩ <;> rw [hts L]
      exacts [hf.val L, h2, h3]
    exact ⟨h4, fun σ hσ ↦ extends_of_step (hd.row n) h.valid h4.cond h4.step h4.dec h4.iff σ hσ⟩
  ext {n ℓ A A' D'} hg := ⟨hg.cond, fun σ hσ ↦ ⟨e n,
    extends_of_step (hd.row n) h.valid hg.cond hg.step hg.dec hg.iff σ hσ⟩⟩

end TopologyByExample.Forcing.MeasuredQSet
