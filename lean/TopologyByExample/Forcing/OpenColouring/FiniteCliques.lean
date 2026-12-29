/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.OpenColouring.BadSlices
import Mathlib.Data.Finset.Sort
import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Combinatorics.DeltaSystem
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Uncountable sets of finite cliques

Let `y` be an injective sequence of reals of length `ω₁`. Suppose that for each countable set of
finite sequences of reals, all sufficiently late points of `y` avoid the bad slices given by
that set and the earlier points. An uncountable set of finite subsets of `ω₁` which are cliques
along `y` has two different members whose union is a clique (`OCAEventuallyAvoids.finPoset_hasCCC`).

For the proof take an uncountable set of finite cliques. We may assume that they form a `Δ`-system,
that the petals have the same number `m` of elements, and that the reals of a petal lie in fixed
neighbourhoods whose different members are joined by the colouring. Some countable set of petals is
dense in all petals, seen as points of the `m`-th power of the reals. Take a clique `F` whose petal
lies beyond the bound for this countable set. As the points of the petal of `F` avoid the
bad slices, an induction on `k ≤ m` gives for all neighbourhoods of the petal of `F` a member of the
countable set in it whose first `k` points are joined to the corresponding points of `F`. For
`k = m` this gives a clique whose union with `F` is a clique.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureVertices CccPrecaliber

/-- A coloured pair remains coloured when its members are enlarged. -/
theorem OCAOpenPair.mono {B x y x' y' : ZFSet.{u}} (h : OCAOpenPair B x y) (hx : x ⊆ x')
    (hy : y ⊆ y') : OCAOpenPair B x' y' :=
  let ⟨s, hs, t, ht, hst, hsx, hty⟩ := h
  ⟨s, hs, t, ht, hst, fun _ h ↦ hx (hsx h), fun _ h ↦ hy (hty h)⟩

/-- The colouring is symmetric if its basis is symmetric. -/
theorem OCAOpenPair.symm {B x y : ZFSet.{u}} (hB : OCABasisSymm B) (h : OCAOpenPair B x y) :
    OCAOpenPair B y x :=
  let ⟨s, hs, t, ht, hst, hsx, hty⟩ := h
  ⟨t, ht, s, hs, hB _ _ hst, hty, hsx⟩

/-- A finite set of ordinals has an increasing enumeration. -/
private theorem exists_increasing {S : Set ZFSet.{u}} (hS : S.Finite)
    (ho : ∀ x ∈ S, ZFSet.IsOrdinal x) : ∃ m, ∃ f : Fin m → ZFSet.{u},
      (∀ i j, i < j → f i ∈ f j) ∧ ∀ x, x ∈ S ↔ ∃ i, f i = x := by
  classical
  let T := hS.toFinset.image ZFSet.rank
  have hT (i) : ∃ x ∈ S, x.rank = T.orderEmbOfFin rfl i := by
    obtain ⟨x, hx, h⟩ := Finset.mem_image.mp (T.orderEmbOfFin_mem rfl i)
    exact ⟨x, hS.mem_toFinset.mp hx, h⟩
  choose f hf hfr using hT
  have hinj {x y : ZFSet.{u}} (hx : x ∈ S) (hy : y ∈ S) (h : x.rank < y.rank) : x ∈ y := by
    rcases (ho x hx).mem_trichotomous (ho y hy) with h' | rfl | h'
    exacts [h', (lt_irrefl _ h).elim, (h.asymm (ZFSet.rank_lt_of_mem h')).elim]
  refine ⟨_, f, fun i j h ↦ hinj (hf i) (hf j) ?_, fun x ↦ ⟨fun hx ↦ ?_, fun ⟨i, h⟩ ↦ h ▸ hf i⟩⟩
  · rw [hfr, hfr]
    exact (T.orderEmbOfFin rfl).strictMono h
  · have hx' : x.rank ∈ Set.range (T.orderEmbOfFin rfl) := by
      rw [Finset.range_orderEmbOfFin]
      exact Finset.mem_image_of_mem _ (hS.mem_toFinset.mpr hx)
    obtain ⟨i, hi⟩ := hx'
    refine ⟨i, ?_⟩
    rcases (ho _ (hf i)).mem_trichotomous (ho x hx) with h | h | h
    · exact ((hfr i).trans hi ▸ ZFSet.rank_lt_of_mem h).false.elim
    · exact h
    · exact ((hfr i).trans hi ▸ ZFSet.rank_lt_of_mem h).false.elim

/-- Finitely many reals forming a clique have neighbourhoods which are joined to each other. -/
private theorem exists_box {B : ZFSet.{u}} {m : ℕ} {x : Fin m → ZFSet.{u}}
    (hx : ∀ i, ZFSet.IsFunc ZFSet.omega ZFSet.omega (x i))
    (h : ∀ i j, i ≠ j → OCAOpenPair B (x i) (x j)) : ∃ V : Fin m → ZFSet.{u},
      (∀ i, V i ∈ finSeqs ZFSet.omega ∧ V i ⊆ x i) ∧ ∀ i j, i ≠ j → OCAOpenPair B (V i) (V j) := by
  have hL (i j) : ∃ L : ℕ, i ≠ j → ∀ N ≥ L,
      OCAOpenPair B (restrict (x i) (zfNat N)) (restrict (x j) (zfNat N)) := by
    by_cases hne : i = j
    · exact ⟨0, fun h ↦ (h hne).elim⟩
    obtain ⟨s, hs, t, ht, hst, hsx, htx⟩ := h i j hne
    obtain ⟨a, ha, hsf⟩ := mem_finSeqs.mp hs
    obtain ⟨b, hb, htf⟩ := mem_finSeqs.mp ht
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
    have hle {c N : ℕ} (h : c ≤ N) : zfNat.{u} c ⊆ zfNat N := fun z hz ↦ by
      obtain ⟨d, hd, rfl⟩ := mem_zfNat_nat_iff.mp hz
      exact zfNat_mem_iff.mpr (hd.trans_le h)
    refine ⟨max a b, fun _ N hN ↦ ⟨s, hs, t, ht, hst, ?_, ?_⟩⟩
    · exact (oca_restrict_omega (hx i) (zfNat_mem_omega N)).2.2.2 s hs hsx
        ((dom_eq_of_isFunc hsf).symm ▸ hle ((le_max_left a b).trans hN))
    · exact (oca_restrict_omega (hx j) (zfNat_mem_omega N)).2.2.2 t ht htx
        ((dom_eq_of_isFunc htf).symm ▸ hle ((le_max_right a b).trans hN))
  choose L hL using hL
  let N := Finset.univ.sup fun p : Fin m × Fin m ↦ L p.1 p.2
  refine ⟨fun i ↦ restrict (x i) (zfNat N), fun i ↦ ?_, fun i j hne ↦ hL i j hne N
    (Finset.le_sup (f := fun p : Fin m × Fin m ↦ L p.1 p.2) (Finset.mem_univ (i, j)))⟩
  have h := oca_restrict_omega (hx i) (zfNat_mem_omega N)
  exact ⟨h.1, h.2.2.1⟩

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The sequence `e` of length `m` enumerates `F \ r` in increasing order, and its `i`-th entry has
its value under `y` in the neighbourhood given by `V i`. -/
private def Enum (O y r V m F e : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc m O e ∧ (∀ j ∈ m, ∀ i ∈ j, apply e i ∈ apply e j) ∧
    (∀ a ∈ O, a ∈ F ∧ a ∉ r ↔ ∃ i ∈ m, apply e i = a) ∧ ∀ i ∈ m, apply V i ⊆ apply y (apply e i)

/-- An uncountable set of finite cliques has an uncountable subset which forms a `Δ`-system such
that the reals of the petals lie in fixed neighbourhoods which are joined to each other. -/
private theorem exists_uniform {B y A : ZFSet.{u}} (hB : B ∈ M) (hy : y ∈ M)
    (hyr : ∀ α ∈ aleph1In M, ZFSet.IsFunc ZFSet.omega ZFSet.omega (apply y α)) (hA : A ∈ M)
    (hAs : ∀ F ∈ A, F ⊆ aleph1In M ∧ IsFiniteIn M F)
    (hAc : ∀ F ∈ A, ∀ a ∈ F, ∀ b ∈ F, a ≠ b → OCAOpenPair B (apply y a) (apply y b))
    (hAu : ¬ IsCountableIn M A) :
    ∃ A' ∈ M, A' ⊆ A ∧ ¬ IsCountableIn M A' ∧ ∃ r ∈ M,
      (∀ F ∈ A', ∀ F' ∈ A', F ≠ F' → F ∩ F' = r) ∧
      ∃ (m : ℕ) (V : Fin m → ZFSet.{u}), (∀ i, V i ∈ finSeqs ZFSet.omega) ∧
        (∀ i j, i ≠ j → OCAOpenPair B (V i) (V j)) ∧ ∃ f ∈ M, ∀ F ∈ A',
          Enum (aleph1In M) y r (zfFinSeq m V) (zfNat m) F (apply f F) := by
  have hO := aleph1In_mem (M := M)
  have hω := omega_mem (M := M)
  have hS := finSeqs_mem_of_mem hω
  have hSS := finSeqs_mem_of_mem hS
  have hOS := finSeqs_mem_of_mem hO
  obtain ⟨A₁, hA₁, hA₁s, hA₁u, r, hr, hrA⟩ := delta_system_lemma hA hAu fun F hF ↦ (hAs F hF).2
  let R (F V : ZFSet.{u}) : Prop := ∃ m ∈ ZFSet.omega.{u}, ZFSet.IsFunc m (finSeqs ZFSet.omega) V ∧
    (∀ i ∈ m, ∀ j ∈ m, i ≠ j → OCAOpenPair B (apply V i) (apply V j)) ∧
      ∃ e ∈ finSeqs (aleph1In M), Enum (aleph1In M) y r V m F e
  have hEnum (V F m e : ℕ) : DefinablePred M fun ρ ↦
      Enum (aleph1In M) y r (ρ V) (ρ m) (ρ F) (ρ e) := by
    unfold Enum
    zfdef
  have hR : Definable2 M R := by
    unfold R
    zfdef [hEnum _ _ _ _, definable_ocaOpenPair hB (.apply (.var _) (.var _))
      (.apply (.var _) (.var _))]
  have hRt (F) (hF : F ∈ A₁) : ∃ V ∈ finSeqs (finSeqs ZFSet.omega.{u}), R F V := by
    obtain ⟨hFO, hFf⟩ := hAs F (hA₁s hF)
    obtain ⟨m, e, he, hes⟩ := exists_increasing (S := {x | x ∈ F ∧ x ∉ r})
      ((IsFiniteIn.finite hFf).subset fun _ h ↦ h.1) fun x hx ↦
        isOrdinal_aleph1In.mem (hFO hx.1)
    have heF (i) : e i ∈ F := ((hes _).mpr ⟨i, rfl⟩).1
    have heO (i) : e i ∈ aleph1In M := hFO (heF i)
    obtain ⟨V, hV, hVV⟩ := exists_box (fun i ↦ hyr _ (heO i)) fun i j hne ↦ hAc F (hA₁s hF) _
      (heF i) _ (heF j) fun h ↦ hne <| by
        rcases lt_trichotomy i j with h' | h' | h'
        exacts [(ZFSet.mem_irrefl _ (h ▸ he i j h')).elim, h',
          (ZFSet.mem_irrefl _ (h ▸ he j i h')).elim]
    have hVf := tuple_func (A := finSeqs ZFSet.omega) fun i ↦ (hV i).1
    refine ⟨zfFinSeq m V, mem_finSeqs.mpr ⟨_, zfNat_mem_omega m, hVf⟩, zfNat m, zfNat_mem_omega m,
      hVf, fun i hi j hj hne ↦ ?_, zfFinSeq m e, mem_finSeqs.mpr ⟨_, zfNat_mem_omega m,
        tuple_func heO⟩, tuple_func heO, fun j hj i hi ↦ ?_, fun a ha ↦ (hes a).trans ?_,
          fun i hi ↦ ?_⟩
    · obtain ⟨i, rfl⟩ := index_cases hi
      obtain ⟨j, rfl⟩ := index_cases hj
      rw [tuple_apply, tuple_apply]
      exact hVV i j fun h ↦ hne (h ▸ rfl)
    · obtain ⟨j, rfl⟩ := index_cases hj
      obtain ⟨i, h, rfl⟩ := mem_zfNat_nat_iff.mp hi
      rw [tuple_apply, tuple_apply e ⟨i, h.trans j.isLt⟩]
      exact he _ _ h
    · refine ⟨fun ⟨i, h⟩ ↦ ⟨_, index_mem i, (tuple_apply e i).trans h⟩, fun ⟨i, hi, h⟩ ↦ ?_⟩
      obtain ⟨i, rfl⟩ := index_cases hi
      exact ⟨i, (tuple_apply e i).symm.trans h⟩
    · obtain ⟨i, rfl⟩ := index_cases hi
      rw [tuple_apply, tuple_apply]
      exact (hV i).2
  -- one choice of neighbourhoods is good for uncountably many cliques
  obtain ⟨V, hV, hVu⟩ : ∃ V ∈ finSeqs (finSeqs ZFSet.omega.{u}),
      ¬ IsCountableIn M (ZFSet.sep (fun F ↦ R F V) A₁) := by
    by_contra! hno
    refine hA₁u (isCountableIn_of_cover (R := fun V F ↦ R F V) hSS hA₁
      (hasInjectionIn_trans hSS hS hω (hasInjectionIn_finSeqs_map hS hω
        isCountableIn_finSeqs_omega) isCountableIn_finSeqs_omega) (by zfdef [hR]) hno hRt)
  have hVM := trans hSS hV
  have hA₂ : ZFSet.sep (fun F ↦ R F V) A₁ ∈ M := sep_mem_of_definable (by zfdef [hR]) hA₁
  obtain ⟨m, hm, hVf⟩ := mem_finSeqs.mp hV
  have hmM := trans hω hm
  have hRm {F} (h : R F V) : (∀ i ∈ m, ∀ j ∈ m, i ≠ j → OCAOpenPair B (apply V i) (apply V j)) ∧
      ∃ e ∈ finSeqs (aleph1In M), Enum (aleph1In M) y r V m F e := by
    obtain ⟨m', -, h1, h2⟩ := h
    obtain rfl := (dom_eq_of_isFunc h1).symm.trans (dom_eq_of_isFunc hVf)
    exact h2
  obtain ⟨f, hf, -, hfs⟩ := exists_selector_of_definable hA₂ hOS
    (P := fun F e ↦ Enum (aleph1In M) y r V m F e) (by unfold Enum; zfdef)
      fun F hF ↦ (hRm (ZFSet.mem_sep.mp hF).2).2
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨V, hVS, rfl⟩ := tuple_cases hVf
  obtain ⟨F₀, hF₀, -⟩ := exists_ne_of_uncountable hA₂ hVu
  refine ⟨_, hA₂, fun F hF ↦ hA₁s (ZFSet.mem_sep.mp hF).1, hVu, r, hr, fun F hF F' hF' ↦
    hrA F (ZFSet.mem_sep.mp hF).1 F' (ZFSet.mem_sep.mp hF').1, m, V, hVS, fun i j hne ↦ ?_, f, hf,
      hfs⟩
  have h := (hRm (ZFSet.mem_sep.mp hF₀).2).1 _ (index_mem i) _ (index_mem j) fun h ↦
    hne (Fin.ext (zfNat_injective h))
  rwa [tuple_apply, tuple_apply] at h

/-- For each countable set of finite sequences, all sufficiently late points avoid its bad
slices, including those obtained using a tuple of earlier points as parameters. -/
@[expose] def OCAEventuallyAvoids (M : Set ZFSet.{u}) [TransitiveModel M] (X B y : ZFSet.{u}) :
    Prop :=
  ∀ W ∈ cntSubsetsIn M (finSeqs X), ∃ δ ∈ aleph1In M,
    ∀ α ∈ aleph1In M, δ ∈ α → ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ n,
      ∀ z ∈ finSeqs (ran (restrict y α)), ZFSet.IsFunc k (ran (restrict y α)) z →
      ∀ V ∈ finSeqs (finSeqs ZFSet.omega.{u}), ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V →
        ¬ ocaBadSlicePred X B W n k z V (apply y α)

/-- A listing of the countable sets can give the bounds for eventual avoidance. -/
theorem ocaEventuallyAvoids_of_list {X B eW y : ZFSet.{u}}
    (hes : ∀ W ∈ cntSubsetsIn M (finSeqs X), ∃ δ ∈ aleph1In M, apply eW δ = W)
    (hya : ∀ α ∈ aleph1In M, ∀ δ ∈ α, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ n,
      ∀ z ∈ finSeqs (ran (restrict y α)), ZFSet.IsFunc k (ran (restrict y α)) z →
      ∀ V ∈ finSeqs (finSeqs ZFSet.omega.{u}), ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V →
        ¬ ocaBadSlicePred X B (apply eW δ) n k z V (apply y α)) :
    OCAEventuallyAvoids M X B y := by
  intro W hW
  obtain ⟨δ, hδ, rfl⟩ := hes W hW
  exact ⟨δ, hδ, fun α hα hδα ↦ hya α hα δ hδα⟩

/-- **The chain condition.** An uncountable set of finite cliques has two different members whose
union is a clique. -/
theorem OCAEventuallyAvoids.finPoset_hasCCC {X B y A : ZFSet.{u}}
    (havoid : OCAEventuallyAvoids M X B y) (hX : X ∈ M) (hB : B ∈ M) (hy : y ∈ M)
    (hA : A ∈ M) (hXs : X ⊆ omegaFunsIn M) (hsymm : OCABasisSymm B)
    (hyi : IsInjection (aleph1In M) X y)
    (hAs : ∀ F ∈ A, F ⊆ aleph1In M ∧ IsFiniteIn M F)
    (hAc : ∀ F ∈ A, ∀ a ∈ F, ∀ b ∈ F, a ≠ b → OCAOpenPair B (apply y a) (apply y b))
    (hAu : ¬ IsCountableIn M A) :
    ∃ F ∈ A, ∃ F' ∈ A, F ≠ F' ∧ ∀ a ∈ F ∪ F', ∀ b ∈ F ∪ F', a ≠ b →
      OCAOpenPair B (apply y a) (apply y b) := by
  have hO := aleph1In_mem (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  have hω := omega_mem (M := M)
  have hS := finSeqs_mem_of_mem hω
  have hSS := finSeqs_mem_of_mem hS
  have hXS := finSeqs_mem_of_mem hX
  have hyX {α} (hα : α ∈ aleph1In M) : apply y α ∈ X := apply_mem_codomain hyi.1 hα
  have hyr (α) (hα : α ∈ aleph1In M) := (mem_omegaFunsIn.mp (hXs (hyX hα))).2
  obtain ⟨A', hA', hA's, hA'u, r, hr, hrA, m, V, hVS, hVV, f, hf, hfE⟩ :=
    exists_uniform hB hy hyr hA hAs hAc hAu
  have hmω := zfNat_mem_omega.{u} m
  have hmM := trans hω hmω
  -- the points of the petal of `F`
  let e (F : ZFSet.{u}) (i : Fin m) : ZFSet.{u} := apply (apply f F) (zfNat i)
  have heO {F} (hF : F ∈ A') (i : Fin m) : e F i ∈ aleph1In M :=
    apply_mem_codomain (hfE F hF).1 (index_mem i)
  have heF {F} (hF : F ∈ A') (a) (ha : a ∈ F) (har : a ∉ r) : ∃ i, e F i = a := by
    have haO := (hAs F (hA's hF)).1 ha
    obtain ⟨i, hi, h⟩ := ((hfE F hF).2.2.1 a haO).mp ⟨ha, har⟩
    obtain ⟨i, rfl⟩ := index_cases hi
    exact ⟨i, h⟩
  have heFr {F} (hF : F ∈ A') (i) : e F i ∈ F ∧ e F i ∉ r :=
    ((hfE F hF).2.2.1 _ (heO hF i)).mpr ⟨_, index_mem i, rfl⟩
  have heV {F} (hF : F ∈ A') (i) : V i ⊆ apply y (e F i) := by
    have h := (hfE F hF).2.2.2 _ (index_mem i)
    rwa [tuple_apply] at h
  have hAr {F F'} (hF : F ∈ A') (hF' : F' ∈ A') (hne : F ≠ F') {a} (h : a ∈ r) : a ∈ F ∧ a ∈ F' :=
    ZFSet.mem_inter.mp ((hrA F hF F' hF' hne).symm ▸ h)
  -- a countable set of cliques whose petals are dense
  obtain ⟨F₀, hF₀, -⟩ := exists_ne_of_uncountable hA' hA'u
  let Near (U F : ZFSet.{u}) : Prop :=
    ∀ i ∈ zfNat.{u} m, apply U i ⊆ apply y (apply (apply f F) i)
  have hNear : Definable2 M Near := by
    unfold Near
    zfdef
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hSS hA'
    (P := fun U F ↦ (∃ F' ∈ A', Near U F') → Near U F) (by zfdef [hNear]) fun U _ ↦ by
      by_cases h : ∃ F' ∈ A', Near U F'
      · exact ⟨h.choose, h.choose_spec.1, fun _ ↦ h.choose_spec.2⟩
      · exact ⟨F₀, hF₀, fun h' ↦ (h h').elim⟩
  let C := ran g
  have hC : C ∈ M := ran_mem hg
  have hCs {F} (hF : F ∈ C) : F ∈ A' :=
    let ⟨_, h⟩ := mem_ran.mp hF; (ZFSet.pair_mem_prod.mp (hgf.1 h)).2
  have hCc : IsCountableIn M C := isCountableIn_of_hasInjectionIn hC hSS
    (hasInjectionIn_ran_of_func hSS hg hgf) (hasInjectionIn_trans hSS hS hω
      (hasInjectionIn_finSeqs_map hS hω isCountableIn_finSeqs_omega) isCountableIn_finSeqs_omega)
  -- the corresponding set of sequences of reals and its avoidance bound
  let Seq (u F : ZFSet.{u}) : Prop := ZFSet.IsFunc (zfNat m) X u ∧
    ∀ i ∈ zfNat.{u} m, apply u i = apply y (apply (apply f F) i)
  have hSeq : Definable2 M Seq := by
    unfold Seq
    zfdef
  have hW : ZFSet.sep (fun u ↦ ∃ F ∈ C, Seq u F) (finSeqs X) ∈ M :=
    sep_mem_of_definable (by zfdef [hSeq]) hXS
  obtain ⟨δ, hδ, hya⟩ := havoid _ ((mem_cntSubsetsIn hXS).mpr ⟨hW, ZFSet.sep_subset,
    SouslinPair.countable_of_relation hW hC hCc hSeq (fun u hu ↦ (ZFSet.mem_sep.mp hu).2)
      fun u _ u' _ F _ h h' ↦ by
        obtain ⟨p, -, rfl⟩ := tuple_cases h.1
        obtain ⟨p', -, rfl⟩ := tuple_cases h'.1
        refine congrArg _ (funext fun i ↦ ?_)
        have h := (h.2 _ (index_mem i)).trans (h'.2 _ (index_mem i)).symm
        rwa [tuple_apply, tuple_apply] at h⟩)
  -- a clique whose petal lies beyond this bound
  obtain ⟨F, hF, hFC, hFδ⟩ : ∃ F ∈ A', F ∉ C ∧ ∀ i, δ ∈ e F i := by
    by_contra! hno
    have hδM := trans hO hδ
    have hδ1 := insert_mem hδM hδM
    have hU : ZFSet.sep (fun F ↦ ∃ a ∈ insert δ δ, a ∈ F ∧ a ∉ r) A' ∈ M :=
      sep_mem_of_definable (by zfdef) hA'
    refine hA'u (isCountableIn_of_subset hA' (union_mem hC hU) (fun F hF ↦ ?_)
      (isCountableIn_union hC hU hCc (SouslinPair.countable_of_relation hU hδ1
        (isCountableIn_insert hδM hδM (isCountableIn_of_mem_aleph1In hδ))
        (R := fun F a ↦ a ∈ F ∧ a ∉ r) (by zfdef) (fun F hF ↦ (ZFSet.mem_sep.mp hF).2) ?_)))
    · by_cases hFC : F ∈ C
      · exact ZFSet.mem_union.mpr (.inl hFC)
      obtain ⟨i, hi⟩ := hno F hF hFC
      refine ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hF, e F i, ?_, heFr hF i⟩))
      rcases (ho.mem (heO hF i)).mem_trichotomous (ho.mem hδ) with h | h | h
      exacts [ZFSet.mem_insert_of_mem _ h, h ▸ ZFSet.mem_insert _ _, (hi h).elim]
    · intro F hF F' hF' a _ h h'
      by_contra hne
      exact h.2 (hrA F (ZFSet.mem_sep.mp hF).1 F' (ZFSet.mem_sep.mp hF').1 hne ▸
        ZFSet.mem_inter.mpr ⟨h.1, h'.1⟩)
  have hdense (k : ℕ) (hk : k ≤ m) : ∀ U : Fin m → ZFSet.{u},
      (∀ i, U i ∈ finSeqs ZFSet.omega ∧ U i ⊆ apply y (e F i)) → ∃ F' ∈ C,
        (∀ i, U i ⊆ apply y (e F' i)) ∧
          ∀ i : Fin m, (i : ℕ) < k → OCAOpenPair B (apply y (e F' i)) (apply y (e F i)) := by
    have hFe := (hfE F hF).2.1
    induction k with
    | zero =>
      intro U hU
      have hUS : zfFinSeq m U ∈ finSeqs (finSeqs ZFSet.omega) :=
        mem_finSeqs.mpr ⟨_, hmω, tuple_func fun i ↦ (hU i).1⟩
      have h := hgs _ hUS ⟨F, hF, fun i hi ↦ by
        obtain ⟨i, rfl⟩ := index_cases hi
        rw [tuple_apply]
        exact (hU i).2⟩
      refine ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hgf hUS⟩, fun i ↦ ?_, fun i hi ↦
        (Nat.not_lt_zero _ hi).elim⟩
      have h := h _ (index_mem i)
      rwa [tuple_apply] at h
    | succ k ih =>
      intro U hU
      let k' : Fin m := ⟨k, hk⟩
      let α := e F k'
      have hα : α ∈ aleph1In M := heO hF k'
      -- the first points of the petal, as a sequence of earlier points
      let z : Fin k → ZFSet.{u} := fun j ↦ apply y (e F ⟨j, j.isLt.trans hk⟩)
      have hz (j) : z j ∈ ran (restrict y α) := mem_ran.mpr ⟨_, pair_mem_restrict.mpr
        ⟨pair_apply_mem_of_isFunc hyi.1 (heO hF _),
        hFe _ (index_mem k') _ (zfNat_mem_iff.mpr j.isLt)⟩⟩
      have hzf := tuple_func hz
      have hUf := tuple_func fun i ↦ (hU i).1
      have hbad := hya α hα (hFδ k') _ hmω _ (index_mem k') _
        (mem_finSeqs.mpr ⟨_, zfNat_mem_omega k, hzf⟩) hzf _ (mem_finSeqs.mpr ⟨_, hmω, hUf⟩) hUf
      by_contra hno
      refine hbad ⟨fun s hs hsx ↦ ?_, fun ⟨u, huW, hin, hop⟩ ↦ hno ?_⟩
      · obtain ⟨t, ht, htx, hst, hUt⟩ : ∃ t ∈ finSeqs ZFSet.omega.{u}, t ⊆ apply y α ∧ s ⊆ t ∧
            U k' ⊆ t := by
          rcases oca_finSeq_comparable (hyr α hα) hs (hU k').1 hsx (hU k').2 with h | h
          exacts [⟨_, (hU k').1, (hU k').2, h, fun _ h ↦ h⟩, ⟨s, hs, hsx, fun _ h ↦ h, h⟩]
        obtain ⟨F', hF', hUF, hop⟩ := ih (Nat.le_of_succ_le hk) (Function.update U k' t) fun i ↦ by
          by_cases hi : i = k'
          · subst hi
            rw [Function.update_self]
            exact ⟨ht, htx⟩
          · rw [Function.update_of_ne hi]
            exact hU i
        have huf := tuple_func fun i ↦ hyX (heO (hCs hF') i)
        have hUF' (i) : U i ⊆ apply y (e F' i) := fun _ h ↦ hUF i <| by
          by_cases hi : i = k'
          · subst hi
            rw [Function.update_self]
            exact hUt h
          · rwa [Function.update_of_ne hi]
        have huW : zfFinSeq m (fun i ↦ apply y (e F' i)) ∈
            ZFSet.sep (fun u ↦ ∃ F ∈ C, Seq u F) (finSeqs X) :=
          ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨_, hmω, huf⟩, F', hF', huf, fun i hi ↦ by
            obtain ⟨i, rfl⟩ := index_cases hi
            exact tuple_apply _ i⟩
        refine ⟨_, huW, ⟨huW, huf, fun i hi ↦ ?_, fun j hj ↦ ?_⟩, ?_⟩
        · obtain ⟨i, rfl⟩ := index_cases hi
          rw [tuple_apply, tuple_apply]
          exact hUF' i
        · obtain ⟨j, rfl⟩ := index_cases hj
          rw [tuple_apply, tuple_apply _ (⟨j, j.isLt.trans hk⟩ : Fin m)]
          exact hop _ j.isLt
        · have h := hUF k'
          rw [Function.update_self] at h
          rw [tuple_apply _ k']
          exact fun _ h' ↦ h (hst h')
      · obtain ⟨-, F', hF', -, huF⟩ := ZFSet.mem_sep.mp huW
        obtain ⟨-, -, hUu, hzu⟩ := hin
        refine ⟨F', hF', fun i ↦ ?_, fun i hi ↦ ?_⟩
        · have h := hUu _ (index_mem i)
          rwa [tuple_apply, huF _ (index_mem i)] at h
        · rcases (Nat.lt_succ_iff_lt_or_eq.mp hi) with hi | hi
          · have h := hzu _ (zfNat_mem_iff.mpr hi)
            rwa [huF _ (index_mem i), tuple_apply z ⟨i, hi⟩] at h
          · obtain rfl : i = k' := Fin.ext hi
            rwa [huF _ (index_mem k')] at hop
  obtain ⟨F', hF', hVF, hop⟩ := hdense m le_rfl V fun i ↦ ⟨hVS i, heV hF i⟩
  have hF'A := hCs hF'
  have hne : F ≠ F' := fun h ↦ hFC (h ▸ hF')
  have hcross {a b} (ha : a ∈ F) (hb : b ∈ F') (hab : a ≠ b) :
      OCAOpenPair B (apply y a) (apply y b) := by
    by_cases har : a ∈ r
    · exact hAc F' (hA's hF'A) a (hAr hF hF'A hne har).2 b hb hab
    by_cases hbr : b ∈ r
    · exact hAc F (hA's hF) a ha b (hAr hF hF'A hne hbr).1 hab
    obtain ⟨i, rfl⟩ := heF hF a ha har
    obtain ⟨j, rfl⟩ := heF hF'A b hb hbr
    by_cases hij : i = j
    · exact hij ▸ (hop i i.isLt).symm hsymm
    · exact (hVV i j hij).mono (heV hF i) (hVF j)
  refine ⟨F, hA's hF, F', hA's hF'A, hne, fun a ha b hb hab ↦ ?_⟩
  rcases ZFSet.mem_union.mp ha with ha | ha <;> rcases ZFSet.mem_union.mp hb with hb | hb
  exacts [hAc F (hA's hF) a ha b hb hab, hcross ha hb hab, (hcross hb ha hab.symm).symm hsymm,
    hAc F' (hA's hF'A) a ha b hb hab]

/-- The chain condition from a listing of all countable sets of finite sequences of points. -/
theorem oca_finPoset_hasCCC {X B eW y A : ZFSet.{u}} (hX : X ∈ M) (hB : B ∈ M) (hy : y ∈ M)
    (hA : A ∈ M) (hXs : X ⊆ omegaFunsIn M) (hsymm : OCABasisSymm B)
    (hyi : IsInjection (aleph1In M) X y)
    (hes : ∀ W ∈ cntSubsetsIn M (finSeqs X), ∃ δ ∈ aleph1In M, apply eW δ = W)
    (hya : ∀ α ∈ aleph1In M, ∀ δ ∈ α, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ n,
      ∀ z ∈ finSeqs (ran (restrict y α)), ZFSet.IsFunc k (ran (restrict y α)) z →
      ∀ V ∈ finSeqs (finSeqs ZFSet.omega.{u}), ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V →
        ¬ ocaBadSlicePred X B (apply eW δ) n k z V (apply y α))
    (hAs : ∀ F ∈ A, F ⊆ aleph1In M ∧ IsFiniteIn M F)
    (hAc : ∀ F ∈ A, ∀ a ∈ F, ∀ b ∈ F, a ≠ b → OCAOpenPair B (apply y a) (apply y b))
    (hAu : ¬ IsCountableIn M A) :
    ∃ F ∈ A, ∃ F' ∈ A, F ≠ F' ∧ ∀ a ∈ F ∪ F', ∀ b ∈ F ∪ F', a ≠ b →
      OCAOpenPair B (apply y a) (apply y b) :=
  (ocaEventuallyAvoids_of_list hes hya).finPoset_hasCCC hX hB hy hA hXs hsymm hyi
    hAs hAc hAu

end TopologyByExample.Forcing
