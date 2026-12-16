# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Minimal asymptotic bases from a diverging number of disjoint representations

## Original statement

    For every integer $h\ge 2$, does every asymptotic basis $A$ of order $h$ satisfying $f_A(n)\to+\infty$ as $n\to+\infty$ contain a minimal asymptotic basis of order $h$?

## Source or original work

    Paul Erdős and Melvyn B. Nathanson, Partitions of Bases into Disjoint Unions of Bases, Journal of Number Theory 29 (1988), pp. 1–9. Section 3, Open Problems, item 3, printed and PDF p. 8, the old question on divergence including order two.

## Definitions and assumptions

    A set $A\subseteq\mathbb Z$ is an asymptotic basis of order $h$ if every sufficiently large integer $n$ has a representation $n=a_1+\cdots+a_h$ with $a_1\le\cdots\le a_h$ and all $a_i\in A$. Repetition within a representation is allowed. Two representations are disjoint if their sets of participating values are disjoint.
    
    For each $n$, let $f_A(n)$ be the maximum size of a pairwise disjoint family of these representations, with value $+\infty$ if the sizes of finite such families are unbounded. A basis $B$ is minimal of order $h$ if no proper subset of $B$ is an asymptotic basis of order $h$.
